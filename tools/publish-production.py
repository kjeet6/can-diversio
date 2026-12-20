"""Export the local site and publish it to candiversio.cat from production."""

from __future__ import annotations

import argparse
import ftplib
import os
import ssl
import subprocess
import sys
import time
from pathlib import Path
from urllib.request import urlopen


ROOT = Path(__file__).resolve().parents[1]
DIST = Path(os.environ.get("CAN_DIVERSIO_DIST", ROOT / "sites/can-diversio-preview/dist"))
FTP_HOST = "ftp.candiversio.cat"
FTP_USER = "candiver39"
KEYCHAIN_SERVICE = "can-diversio-cdmon-ftp"
LOCAL_ORIGIN = "http://localhost:8092"
PUBLIC_ROOT_FILES = {".htaccess", "robots.txt", "llms.txt", "sitemap.xml"}
STATIC_EXTENSIONS = {
    ".html", ".css", ".js", ".svg", ".png", ".jpg", ".jpeg", ".webp", ".avif",
    ".gif", ".ico", ".mp4", ".webm", ".woff", ".woff2", ".ttf", ".eot", ".otf",
}


def run(*args: str) -> None:
    subprocess.run(args, cwd=ROOT, check=True)


def require_production() -> bool:
    result = subprocess.run(
        ["git", "branch", "--show-current"],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=True,
    )
    branch = result.stdout.strip()
    if branch != "production":
        print(f"No es publica: branca actual '{branch}', cal 'production'.")
        return False
    return True


def prepare_export() -> None:
    print("Arrencant el web local...")
    run("docker", "compose", "up", "-d", "--wait")
    for attempt in range(30):
        try:
            with urlopen(f"{LOCAL_ORIGIN}/", timeout=3) as response:
                if response.status == 200 and response.geturl().startswith(f"{LOCAL_ORIGIN}/"):
                    break
        except Exception:
            pass
        time.sleep(2)
    else:
        raise RuntimeError(f"El web local no respon a {LOCAL_ORIGIN}/")

    run(
        "docker", "compose", "exec", "-T", "prestashop", "php", "-r",
        '$_SERVER["HTTP_HOST"] = "localhost:8092"; '
        'require "config/config.inc.php"; Tools::clearSmartyCache();',
    )
    print("Generant els fitxers estàtics...")
    run(sys.executable, str(ROOT / "tools/export-site.py"))
    print("Aplicant SEO, correu de reserves i mapa...")
    run(sys.executable, str(ROOT / "tools/postprocess-site.py"), str(DIST))


def validate_export() -> list[Path]:
    if DIST.is_symlink():
        raise RuntimeError("La carpeta d'exportació és un enllaç simbòlic")
    files = []
    for path in sorted(DIST.rglob("*")):
        relative = path.relative_to(DIST)
        if path.is_symlink():
            raise RuntimeError(f"Enllaç simbòlic a l'exportació: {relative}")
        if path.is_dir() or path.name == ".DS_Store":
            continue
        if not path.is_file():
            raise RuntimeError(f"Entrada no publicable: {relative}")
        if relative.as_posix() not in PUBLIC_ROOT_FILES:
            hidden = any(part.startswith(".") for part in relative.parts)
            if hidden or path.suffix.lower() not in STATIC_EXTENSIONS:
                raise RuntimeError(f"Fitxer no previst a l'exportació: {relative}")
        files.append(path)

    if not (DIST / "index.html").is_file():
        raise RuntimeError(f"Falta {DIST / 'index.html'}")
    if "Can Diversió" not in (DIST / "index.html").read_text(encoding="utf-8"):
        raise RuntimeError("La portada exportada no és la de Can Diversió")
    for path in files:
        if path.suffix.lower() == ".html":
            html = path.read_text(encoding="utf-8")
            if "localhost:8092" in html or "localhost:8080" in html:
                raise RuntimeError(f"L'exportació conté enllaços locals: {path}")
    return files


def ftp_password() -> str:
    result = subprocess.run(
        ["security", "find-generic-password", "-a", FTP_USER, "-s", KEYCHAIN_SERVICE, "-w"],
        capture_output=True,
        text=True,
    )
    if result.returncode or not result.stdout.strip():
        raise RuntimeError(
            "Falta la contrasenya FTP al Clauer. Executa la tasca de VS Code "
            "'Can Diversió: configurar FTP' una sola vegada."
        )
    return result.stdout.strip()


def upload(files: list[Path], password: str) -> None:
    print(f"Pujant {len(files)} fitxers a {FTP_HOST}:/web...")
    with ftplib.FTP_TLS(context=ssl.create_default_context(), timeout=30) as ftp:
        ftp.connect(FTP_HOST, 21)
        ftp.login(FTP_USER, password)
        ftp.prot_p()
        ftp.cwd("/web")
        created: set[str] = set()
        for index, path in enumerate(files, 1):
            relative = path.relative_to(DIST).as_posix()
            parent = Path(relative).parent
            if parent != Path("."):
                parts = parent.parts
                for depth in range(1, len(parts) + 1):
                    remote_dir = "/web/" + "/".join(parts[:depth])
                    if remote_dir in created:
                        continue
                    try:
                        ftp.mkd(remote_dir)
                    except ftplib.error_perm:
                        ftp.cwd(remote_dir)
                        ftp.cwd("/web")
                    created.add(remote_dir)
            with path.open("rb") as source:
                ftp.storbinary(f"STOR /web/{relative}", source, blocksize=256 * 1024)
            print(f"[{index}/{len(files)}] {relative}")
    print("Publicació acabada: https://candiversio.cat/")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Comprova la branca i l'exportació, sense publicar")
    args = parser.parse_args()
    if not require_production():
        return 0
    if args.check:
        files = validate_export()
        print(f"Preparat per publicar {len(files)} fitxers des de {DIST}.")
        return 0
    password = ftp_password()
    prepare_export()
    upload(validate_export(), password)
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except Exception as exc:
        print(f"Publicació fallida: {exc}", file=sys.stderr)
        raise SystemExit(1)
