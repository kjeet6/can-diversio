"""Export guest-visible PrestaShop pages as a shareable static preview."""

from pathlib import Path
from shutil import copy2, copytree
from urllib.request import urlopen
from os import environ


ROOT = Path(__file__).resolve().parents[1]
DIST = Path(environ.get("CAN_DIVERSIO_DIST", ROOT / "sites/can-diversio-preview/dist"))
ORIGIN = environ.get("CAN_DIVERSIO_ORIGIN", "http://localhost:8092")

PAGES = (
    "",
    "es/",
    "contacteu-nos",
    "content/7-planeta-magic",
    "content/6-qui-som",
    "content/8-preus",
    "content/2-legal-notice",
    "content/3-terms-and-conditions-of-use",
)


def export_page(route: str) -> None:
    with urlopen(f"{ORIGIN}/{route}", timeout=20) as response:
        if not response.geturl().startswith(f"{ORIGIN}/"):
            raise RuntimeError(f"La pàgina {route or '/'} redirigeix fora del PrestaShop local")
        html = response.read().decode("utf-8")

    if route == "content/7-planeta-magic":
        html = html.replace("Planeta Màgic | Can Diversió", "Parc infantil | Can Diversió")

    # All assets and links must use the hosted origin, never the local Mac.
    html = html.replace(f"{ORIGIN}/", "/")
    html = html.replace(f"{ORIGIN.removeprefix('http:')}/", "/")
    html = html.replace(ORIGIN.replace("/", r"\/"), "")
    for page in PAGES:
        if page and not page.endswith("/"):
            html = html.replace(f'href="/{page}"', f'href="/{page}/"')

    output = DIST / route / "index.html" if route else DIST / "index.html"
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(html, encoding="utf-8")
    print(f"{route or '/'}: {len(html)} bytes")


def main() -> None:
    for route in PAGES:
        export_page(route)

    old_activity = DIST / "content/9-bolera/index.html"
    old_activity.parent.mkdir(parents=True, exist_ok=True)
    old_activity.write_text(
        '<!doctype html><html lang="ca"><head><meta charset="utf-8">'
        '<meta http-equiv="refresh" content="0;url=/content/7-planeta-magic/">'
        '<title>Parc infantil | Can Diversió</title></head><body>'
        '<p><a href="/content/7-planeta-magic/">Ves al parc infantil</a></p>'
        '</body></html>',
        encoding="utf-8",
    )

    copytree(
        ROOT / "prestashop/themes/can-diversio/assets",
        DIST / "themes/can-diversio/assets",
        dirs_exist_ok=True,
    )
    copytree(
        ROOT / "prestashop/themes/hummingbird/assets/fonts",
        DIST / "themes/hummingbird/assets/fonts",
        dirs_exist_ok=True,
    )
    logo = ROOT / "prestashop/img/logo.png"
    if logo.exists():
        (DIST / "img").mkdir(exist_ok=True)
        copy2(logo, DIST / "img/logo.png")


if __name__ == "__main__":
    main()
