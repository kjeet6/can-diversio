"""Apply a reviewed set of exact replacements to the current static site."""
import hashlib
import json
import os
import re
from pathlib import Path

from cloud import MEDIA, PAGES, ROOT_FILES, deploy, read, require, session, validate_files, verify_site, BASE


def patch(files, operations):
    result = files.copy()
    require(isinstance(operations, list) and operations, "Missing mobile changes")
    for op in operations:
        name = op["file"]
        before, after = op["before"], op["after"]
        require(name in files and name != ".htaccess", "Invalid patch target")
        require(isinstance(before, str) and before and isinstance(after, str) and after
                and before != after, "Invalid replacement")
        body = result[name].decode()
        if before not in body and body.count(after) == 1:
            continue
        require(body.count(before) == 1 and after not in body, f"Ambiguous change: {name}")
        print(f"  | {name}  - {before!r}  + {after!r}")
        result[name] = body.replace(before, after, 1).encode()
    changed = {n for n in files if files[n] != result[n]}
    require(changed, "No new changes")
    return result


def mobile(sftp, release, approval):
    target = os.environ.get("TARGET", "proves")
    require(target in {"proves", "production"}, "Invalid target")
    origin = BASE if target == "production" else os.environ.get("STAGING_URL", "")
    require(re.fullmatch(r"https://[a-zA-Z0-9.-]+", origin), "Set an HTTPS origin")
    if target == "proves":
        require(origin.lower() != BASE and os.environ["SSH_HOST"], "Check staging account")
    names = set(PAGES) | ROOT_FILES
    files = {name: read(sftp, "/web/" + name) for name in names}
    require(all(files.values()), "Missing public files")
    for name in PAGES:
        for ref in re.findall(r'(?:src|href)="(/(?:themes|img)/[^"?#]+)', files[name].decode()):
            path = ref.lstrip("/")
            require(re.fullmatch(r"[\w./-]+", path) and not any(
                p.startswith(".") or not p for p in path.split("/")), "Unexpected resource path")
            require(path == "img/logo.png" or (path.startswith(("themes/can-diversio/assets/",
                    "themes/hummingbird/assets/fonts/")) and Path(path).suffix in MEDIA), "Invalid asset")
            if path not in files:
                files[path] = read(sftp, "/web/" + path)
                require(files[path], "Missing resource")
    operations = json.loads(Path("mobile/changes.json").read_text())
    result = patch(files, operations)
    validate_files(result)
    digest = hashlib.sha256(os.environ["GITHUB_SHA"].encode())
    digest.update((target + origin).encode())
    for name in sorted(result):
        digest.update(name.encode() + b"\0")
        for payload in (files[name], result[name]):
            digest.update(hashlib.sha256(payload).digest())
    code = digest.hexdigest()[:16]
    if not approval:
        with open(os.environ["GITHUB_STEP_SUMMARY"], "a") as summary:
            print("Codi per publicar després de revisar les diferències:", code, file=summary)
        return
    require(code == approval, "Site or branch changed. Repeat preview")
    deploy(sftp, result, release, verify=lambda f: verify_site(f, origin), baseline=files)


if __name__ == "__main__":
    with session() as server:
        mobile(server, os.environ["GITHUB_RUN_ID"] + "-" + os.environ["GITHUB_RUN_ATTEMPT"],
               os.environ.get("APPROVED", "").strip())
