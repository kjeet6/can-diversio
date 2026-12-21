"""Validate a static export and publish with verified, private recovery copies."""
from contextlib import contextmanager
import hashlib
import json
import os
import re
import stat
import tempfile
from pathlib import Path
from urllib.request import urlopen
from xml.etree import ElementTree

BASE = "https://candiversio.cat"
ROUTES = {"/", "/es/", "/contacteu-nos/", "/content/6-qui-som/",
          "/content/7-planeta-magic/", "/content/8-preus/", "/content/9-bolera/"}
PAGES = {route.lstrip("/") + "index.html": route for route in ROUTES}
ROOT_FILES = {"robots.txt", "llms.txt", ".htaccess", "sitemap.xml", "img/logo.png"}
MEDIA = {".js", ".css", ".jpg", ".jpeg", ".png", ".webp", ".svg", ".mp4",
         ".woff", ".woff2", ".ttf", ".eot", ".avif"}


def require(ok, message):
    if not ok:
        raise RuntimeError(message)


def validate(root):
    files = {}
    for path in root.rglob("*"):
        require(not path.is_symlink(), "Unexpected symbolic link")
        if path.is_dir():
            continue
        name = path.relative_to(root).as_posix()
        if ".bak." in name or name.endswith("/assets/preload.html"):
            continue
        asset = name.startswith(("themes/can-diversio/assets/", "themes/hummingbird/assets/fonts/"))
        require(name in PAGES or name in ROOT_FILES or
                (asset and path.suffix in MEDIA and re.fullmatch(r"[\w./-]+", name)
                 and not any(p.startswith(".") for p in path.relative_to(root).parts)),
                f"Unexpected export file: {name}")
        require(path.is_file() and path.stat().st_size, f"Empty file: {name}")
        files[name] = path.read_bytes()
    return validate_files(files)


def validate_files(files):
    require(ROOT_FILES.union(PAGES) <= files.keys(), "Incomplete export")
    urls = ElementTree.fromstring(files["sitemap.xml"]).findall("{*}url/{*}loc")
    require(sorted(n.text for n in urls) == sorted(BASE + r for r in ROUTES), "Invalid sitemap")
    require(b"Sitemap: https://candiversio.cat/sitemap.xml" in files["robots.txt"], "Missing sitemap")
    for name, route in PAGES.items():
        html = files[name].decode()
        require("Can Diversió" in html and not re.search(
            r"localhost|127\.0\.0\.1|Fatal error:|Stack trace:|Symfony Exception", html, re.I),
            f"Invalid page: {route}")
        require(html.count('rel="canonical"') == 1 and
                f'rel="canonical" href="{BASE}{route}"' in html, f"Invalid canonical: {route}")
        require(len(re.findall(r"<h1\b", html, re.I)) == 1, f"Check H1: {route}")
        schemas = re.findall(r'<script type="application/ld\+json"[^>]*>(.*?)</script>', html, re.S)
        require(schemas and all(json.loads(s) for s in schemas), f"Invalid schema: {route}")
        for ref in re.findall(r'(?:src|href)="(/(?:themes|img)/[^"?#]+)', html):
            require(ref in ("/" + n for n in files), f"Missing asset on {route}: {ref}")
    return files


def read(sftp, path):
    try:
        info = sftp.lstat(path)
    except FileNotFoundError:
        return None
    require(stat.S_ISREG(info.st_mode), "Expected regular remote file")
    with sftp.open(path, "rb") as stream:
        return stream.read()


def write_new(sftp, path, data):
    with sftp.open(path, "wx") as stream:
        stream.write(data)
    require(read(sftp, path) == data, "Transfer verification failed")


def verify_site(files, origin=BASE):
    for name, route in {**PAGES, "robots.txt": "/robots.txt", "sitemap.xml": "/sitemap.xml"}.items():
        url = origin + route
        with urlopen(url, timeout=15) as result:
            require(result.status == 200 and result.geturl() == url and result.read() == files[name],
                    f"Public verification failed: {route}")


def deploy(sftp, files, release, verify=verify_site, baseline=None):
    # The private directory must already exist outside the public document root.
    private = "/deploy-backups"
    for folder in (private, "/web"):
        require(stat.S_ISDIR(sftp.lstat(folder).st_mode), "Invalid server layout")
    work = private + "/" + release
    sftp.mkdir(work, 0o700)
    changed = {}
    for name in sorted(files, key=lambda n: (n == "index.html", n in PAGES, n in ROOT_FILES, n)):
        target = "/web/" + name
        parent = "/web"
        for part in name.split("/")[:-1]:
            parent += "/" + part
            require(stat.S_ISDIR(sftp.lstat(parent).st_mode), "Check target directories")
        old = read(sftp, target)
        if baseline is not None:
            require(old == baseline[name], "Site changed since review")
        if old == files[name]:
            continue
        require(old is not None or name.startswith("themes/"), f"Missing baseline: {name}")
        prefix = work + "/" + hashlib.sha256(name.encode()).hexdigest()
        if old is not None:
            write_new(sftp, prefix + ".old", old)
        write_new(sftp, prefix + ".new", files[name])
        sftp.chmod(prefix + ".new", 0o644)
        changed[name] = (old, prefix)
    write_new(sftp, work + "/manifest.json", json.dumps({
        n: {"backup": p + ".old" if old is not None else None,
            "sha256": hashlib.sha256(files[n]).hexdigest()}
        for n, (old, p) in changed.items()}).encode())
    applied = []
    try:
        for name, (old, prefix) in changed.items():
            target = "/web/" + name
            require(read(sftp, target) == old, "Concurrent modification")
            applied.append(name)
            sftp.posix_rename(prefix + ".new", target)
            require(read(sftp, target) == files[name], "Remote mismatch")
        verify(files)
    except Exception:
        failed = []
        for name in reversed(applied):
            old, prefix = changed[name]
            target = "/web/" + name
            try:
                current = read(sftp, target)
                if current == old or old is None:
                    continue
                require(current == files[name], "Concurrent modification")
                write_new(sftp, prefix + ".restore", old)
                sftp.chmod(prefix + ".restore", 0o644)
                sftp.posix_rename(prefix + ".restore", target)
                require(read(sftp, target) == old, "Restore failed")
            except Exception:
                failed.append(name)
        require(not failed, f"Manual recovery needed: {failed}")
        raise


@contextmanager
def session():
    import paramiko
    env = os.environ
    with tempfile.TemporaryDirectory() as temp, paramiko.SSHClient() as client:
        known = Path(temp) / "known_hosts"
        known.write_text(env["SSH_KNOWN_HOSTS"].strip() + "\n")
        client.load_host_keys(str(known))
        client.set_missing_host_key_policy(paramiko.RejectPolicy())
        client.connect(env["SSH_HOST"], port=int(env["SSH_PORT"] or 22),
                       username=env["SSH_USER"], password=env["SSH_PASSWORD"],
                       look_for_keys=False, allow_agent=False, timeout=20)
        with client.open_sftp() as sftp:
            sftp.get_channel().settimeout(30)
            yield sftp


if __name__ == "__main__":
    export = validate(Path("dist"))
    print(f"Validated {len(export)} files")
