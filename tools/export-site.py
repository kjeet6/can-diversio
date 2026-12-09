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
    "content/9-bolera",
    "content/6-qui-som",
    "content/8-preus",
    "content/2-legal-notice",
    "content/3-terms-and-conditions-of-use",
)

# The export has a Spanish homepage and one shared set of inner pages.
SPANISH_INNER_ROUTES = {
    "/es/contactenos": "/contacteu-nos/",
    "/es/content/7-planeta-magico": "/content/7-planeta-magic/",
    "/es/content/9-bolera": "/content/9-bolera/",
    "/es/content/6-quienes-somos": "/content/6-qui-som/",
    "/es/content/8-precios": "/content/8-preus/",
    "/es/content/2-aviso-legal": "/content/2-legal-notice/",
    "/es/content/3-terminos-y-condiciones-de-uso": "/content/3-terms-and-conditions-of-use/",
}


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
            html = html.replace(f'href="/{page}?', f'href="/{page}/?')
            html = html.replace(f'href="/{page}#', f'href="/{page}/#')
    if route == "content/9-bolera":
        html = html.replace('data-bo-contact="/contacteu-nos"', 'data-bo-contact="/contacteu-nos/"')
    if route == "es/":
        for source, target in SPANISH_INNER_ROUTES.items():
            html = html.replace(f'href="{source}"', f'href="{target}"')
            html = html.replace(f'href="{source}?', f'href="{target}?')
            html = html.replace(f'href="{source}#', f'href="{target}#')
            html = html.replace(f'data-cd-warp="{source}"', f'data-cd-warp="{target}"')

    output = DIST / route / "index.html" if route else DIST / "index.html"
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(html, encoding="utf-8")
    print(f"{route or '/'}: {len(html)} bytes")


def main() -> None:
    for route in PAGES:
        export_page(route)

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
