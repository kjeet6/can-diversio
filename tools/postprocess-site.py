"""Post-process the exported static site: SEO meta, reserves@ mailbox, map, no legal pages."""
import json
import re
import shutil
import sys
from html import escape, unescape
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DIST = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "sites/can-diversio-preview/dist"
BASE = "https://candiversio.cat"
SITE_NAME = "Can Diversió"
ASSET_ROOT = "/themes/can-diversio/assets/img/"
COVER = BASE + ASSET_ROOT + "parc-jungla-1000.jpg"
FAVICON = ASSET_ROOT + "favicon-v2.png"
WEBSITE_ID = BASE + "/#website"
BUSINESS_ID = BASE + "/#business"
HOME_ALTERNATES = {"ca": "/", "es": "/es/", "x-default": "/"}
MAIL = "reserves@candiversio.cat"
ADDR_Q = "Carrer+de+la+T%C3%A8cnica+3,+17178+Les+Preses,+Girona"

# 1. delete legal pages
for d in ("content/2-legal-notice", "content/3-terms-and-conditions-of-use"):
    shutil.rmtree(DIST / d, ignore_errors=True)

META = {
    "index.html": ("/", "Can Diversió | Parc Infantil i Festes d’Aniversari",
        "Descobreix Can Diversió, un espai d’oci infantil per jugar, celebrar aniversaris i gaudir en família. Vine a viure una experiència plena de diversió!", "ca_ES"),
    "es/index.html": ("/es/", "Can Diversió – Parque infantil y fiestas en Les Preses",
        "Can Diversió, parque infantil y fiestas de cumpleaños en Les Preses (Girona). Descubre Planeta Màgic y reserva tu visita o la fiesta de tus hijos.", "es_ES"),
    "content/7-planeta-magic/index.html": ("/content/7-planeta-magic/", "Planeta Màgic, parc infantil a Les Preses | Can Diversió",
        "Planeta Màgic, el parc d'oci infantil de Can Diversió a Les Preses: jocs per a nens i nenes de 0 a 12 anys, paquets de festa i reserves per correu.", "ca_ES"),
    "content/9-bolera/index.html": ("/content/9-bolera/", "Bolera i Arcade a Les Preses | Can Diversió",
        "Juga a bitlles i descobreix la sala arcade de Can Diversió a Les Preses (Girona). Consulta tarifes i disponibilitat o demana una pista VIP.", "ca_ES"),
    "content/6-qui-som/index.html": ("/content/6-qui-som/", "Qui som | Can Diversió, parc infantil a Les Preses",
        "Coneix l'equip de Can Diversió, el parc infantil i espai de festes d'aniversari de Les Preses (Girona). Horaris, adreça i com contactar-nos.", "ca_ES"),
    "content/8-preus/index.html": ("/content/8-preus/", "Preus i festes d’aniversari a Les Preses | Can Diversió",
        "Consulta els preus del parc infantil i els paquets d'aniversari de Can Diversió a Les Preses. Reserva per correu a reserves@candiversio.cat.", "ca_ES"),
    "contacteu-nos/index.html": ("/contacteu-nos/", "Contacte i reserves | Can Diversió, Les Preses",
        "Reserva el parc infantil o una festa d'aniversari a Can Diversió. Escriu-nos a reserves@candiversio.cat o ve a Carrer de la Tècnica, 3, Les Preses.", "ca_ES"),
}


def set_head(html, canon, title, desc, locale):
    url = BASE + canon
    home = canon in ("/", "/es/")
    head_title = escape(title, quote=False)
    desc = escape(desc)
    og_title = escape(SITE_NAME if canon == "/" else title)
    image_alt = {
        "ca_ES": "Tobogans i zona de joc del parc infantil Can Diversió a Les Preses",
        "es_ES": "Toboganes y zona de juegos del parque infantil Can Diversió en Les Preses",
    }[locale]
    html = re.sub(r"<title>.*?</title>", f"<title>{head_title}</title>", html, count=1, flags=re.S)
    html = re.sub(r'\s*<meta name="(?:description|robots|twitter:card)"[^>]*>', "", html)
    html = re.sub(r'\s*<link rel="canonical"[^>]*>', "", html)
    html = re.sub(r'\s*<link rel="alternate"[^>]*hreflang[^>]*>', "", html)
    html = re.sub(r'\s*<link rel="(?:shortcut )?icon"[^>]*>', "", html)
    html = re.sub(r'\s*<meta property="og:[^"]*"[^>]*>', "", html)
    alts = "".join(
        f'<link rel="alternate" href="{BASE}{route}" hreflang="{lang}">\n  '
        for lang, route in HOME_ALTERNATES.items()
    ) if home else ""
    block = (f'<meta name="description" content="{desc}">\n  <link rel="canonical" href="{url}">\n  {alts}'
             f'<meta name="robots" content="index, follow, max-image-preview:large">\n'
             f'  <link rel="icon" type="image/png" sizes="256x256" href="{FAVICON}">\n'
             f'  <meta property="og:title" content="{og_title}">\n  <meta property="og:description" content="{desc}">\n'
             f'  <meta property="og:url" content="{url}">\n  <meta property="og:site_name" content="{SITE_NAME}">\n'
             f'  <meta property="og:type" content="website">\n  <meta property="og:locale" content="{locale}">\n'
             f'  <meta property="og:image" content="{COVER}">\n'
             f'  <meta property="og:image:type" content="image/jpeg">\n'
             f'  <meta property="og:image:width" content="1000">\n'
             f'  <meta property="og:image:height" content="564">\n'
             f'  <meta property="og:image:alt" content="{image_alt}">\n'
             f'  <meta name="twitter:card" content="summary_large_image">\n')
    return html.replace("</title>", "</title>\n  " + block, 1)


BUSINESS = {
    "@type": "AmusementPark",
    "@id": BUSINESS_ID,
    "name": SITE_NAME,
    "url": BASE + "/",
    "image": COVER,
    "logo": BASE + "/img/logo.png",
    "email": MAIL,
    "description": "Parc infantil cobert, bolera, sala de jocs arcade i espai de festes d’aniversari a Les Preses (Girona).",
    "priceRange": "4 € - 27,95 €",
    "sameAs": ["https://www.instagram.com/can_diversio/"],
    "areaServed": "Les Preses, la Garrotxa i Girona",
    "address": {
        "@type": "PostalAddress",
        "streetAddress": "Carrer de la Tècnica, 3",
        "postalCode": "17178",
        "addressLocality": "Les Preses",
        "addressRegion": "Girona",
        "addressCountry": "ES",
    },
    "hasMap": f"https://www.google.com/maps?q={ADDR_Q}",
    "openingHoursSpecification": [
        {
            "@type": "OpeningHoursSpecification",
            "dayOfWeek": ["Tuesday", "Wednesday", "Thursday", "Friday"],
            "opens": "16:00",
            "closes": "21:00",
        },
        {
            "@type": "OpeningHoursSpecification",
            "dayOfWeek": ["Saturday", "Sunday"],
            "opens": "11:00",
            "closes": "22:00",
        },
    ],
}


def json_ld_markup(data):
    payload = json.dumps(data, ensure_ascii=False, indent=2).replace("<", r"\u003c")
    return f'<script type="application/ld+json">\n{payload}\n</script>'


def set_schema(html, canon, title, desc, locale):
    url = BASE + canon

    def replace_exported_schema(match):
        if match.group(1):
            return ""
        source = match.group(2).strip()
        try:
            data = json.loads(source)
        except json.JSONDecodeError:
            data = json.loads(unescape(source))
        if not isinstance(data, dict):
            return match.group(0)
        if data.get("@type") in ("Organization", "WebPage", "WebSite", "AmusementPark"):
            return ""
        if data.get("@type") == "BreadcrumbList":
            for entry in data["itemListElement"]:
                if entry["item"].startswith("/"):
                    entry["item"] = BASE + entry["item"]
            return "\n" + json_ld_markup(data)
        return match.group(0)

    html = re.sub(r'\s*<script type="application/ld\+json"( id="cd-schema")?>(.*?)</script>',
                  replace_exported_schema, html, flags=re.S)
    webpage = {
        "@type": "WebPage",
        "@id": url + "#webpage",
        "url": url,
        "name": title,
        "description": desc,
        "inLanguage": locale.replace("_", "-"),
        "isPartOf": {"@id": WEBSITE_ID},
    }
    graph = [webpage]
    if canon == "/":
        website = {
            "@type": "WebSite",
            "@id": WEBSITE_ID,
            "url": BASE + "/",
            "name": SITE_NAME,
            "inLanguage": ["ca-ES", "es-ES"],
            "publisher": {"@id": BUSINESS_ID},
        }
        webpage["mainEntity"] = {"@id": BUSINESS_ID}
        graph.extend((website, BUSINESS))
    schema = json_ld_markup({"@context": "https://schema.org", "@graph": graph})
    schema = schema.replace('type="application/ld+json"', 'type="application/ld+json" id="cd-schema"', 1)
    return html.replace("</head>", schema + "\n</head>", 1)


FAQ = [
 ("Què és Can Diversió?", "Can Diversió és un parc infantil cobert i espai de festes d'aniversari a Les Preses (Girona). Té tobogans, piscina de boles i inflables gegants, i activitats per a totes les edats, dels més petits als avis."),
 ("On és i quin és l'horari?", "Estem al Carrer de la Tècnica, 3, 17178 Les Preses (Girona). Obrim de dimarts a divendres laborables de 16:00 a 21:00, i dissabte i diumenge d'11:00 a 22:00."),
 ("Quant costa l'entrada al parc infantil?", "L'entrada d'1 hora costa 7,90 € els dies laborables i 9,90 € els festius per a nens i nenes de 3 a 12 anys, i 4 € laborables i 6 € festius per a infants de 0 a 2 anys."),
 ("Quins paquets d'aniversari hi ha i quant costen?", "Hi ha tres paquets, amb preu per nen/a: Mini Diversió (90 minuts, de 15,95 € a 17,95 €), Súper Diversió (120 minuts, de 20,95 € a 23,45 €) i Festa Diversió (150 minuts, de 23,95 € a 27,95 €). Tots inclouen l'entrada al parc i un menú. Els preus més baixos són de dimarts a dijous."),
 ("Com es fa una reserva?", "Les reserves es fan per correu electrònic a reserves@candiversio.cat o amb el formulari de la pàgina de contacte."),
 ("Quines normes de seguretat hi ha?", "Els mitjons antilliscants són obligatoris. Els menors de 3 anys han d'anar acompanyats d'una persona adulta."),
]
FAQ_HTML = ('<section class="cd-faq" id="preguntes-frequents" aria-labelledby="cd-faq-title">'
  '<style>.cd-faq{max-width:900px;margin:0 auto;padding:56px 20px;color:#1B0F4A}.cd-faq h2{font-size:clamp(1.6rem,4vw,2.4rem);margin:0 0 20px}'
  '.cd-faq details{background:#fff;border:3px solid #1B0F4A;border-radius:18px;padding:14px 18px;margin:0 0 12px}'
  '.cd-faq summary{cursor:pointer;font-weight:700;font-size:1.05rem}.cd-faq details p{margin:10px 0 0;line-height:1.55}</style>'
  '<h2 id="cd-faq-title">Preguntes freqüents</h2>'
  + "".join(f'<details><summary>{q}</summary><p>{a}</p></details>' for q, a in FAQ)
  + '</section>\n')

MAP_BLOCK = f'''              <div class="ct-map" data-cd-reveal>
                <iframe title="Mapa de Can Diversió a Google Maps" src="https://www.google.com/maps?q={ADDR_Q}&amp;output=embed" width="100%" height="280" style="border:0;border-radius:18px" loading="lazy" referrerpolicy="no-referrer-when-downgrade" allowfullscreen></iframe>
                <p><a href="https://www.google.com/maps/search/?api=1&amp;query={ADDR_Q}" target="_blank" rel="noopener noreferrer">Obre a Google Maps ↗</a></p>
              </div>
'''

# The static export cannot select a contact topic from the request in Smarty.
ACTIVITY_CONTACT = '''<script id="cd-activity-contact">
  document.addEventListener('DOMContentLoaded', function () {
    var params = new URLSearchParams(window.location.search);
    var activity = params.get('activitat');
    if (activity !== 'bolera' && activity !== 'arcade') return;
    var topic = document.querySelector('[data-ct-activity="' + activity + '"]');
    var field = document.getElementById('ct-message');
    if (!topic || !field || field.value) return;
    topic.click();
    var request = params.get('missatge');
    if (activity === 'bolera' && request) {
      field.value = request.slice(0, field.maxLength);
    }
  });
</script>
'''

for path, (canon, title, desc, loc) in META.items():
    f = DIST / path
    html = f.read_text(encoding="utf-8")
    html = set_head(html, canon, title, desc, loc)
    html = set_schema(html, canon, title, desc, loc)
    if path == "index.html":
        if "cd-faq" not in html:
            html = html.replace("</main>", FAQ_HTML + "    </main>", 1)

    # contact details: phone -> email, gmail -> new mailbox
    html = html.replace("lespreses26@gmail.com", MAIL)
    html = html.replace('href="tel:+34621195398"', f'href="mailto:{MAIL}"')
    html = re.sub(r"Reserva al 621 19 53 98", "Reserva per correu", html)
    html = re.sub(r"Truca per reservar · 621 19 53 98", "Reserva per correu", html)
    html = re.sub(r"Truca al 621 19 53 98", "Escriu-nos per reservar", html)
    html = re.sub(r"(aria-label=\"Reserva [^\"]*?) al 621 19 53 98", r"\1 per correu", html)
    html = html.replace("Truca’ns", "Escriu-nos")
    html = html.replace('aria-label="Escriu-nos"', 'aria-label="Escriu-nos"')
    html = html.replace('<b>Telèfon</b> <i><a href="mailto:%s">621 19 53 98</a></i>' % MAIL,
                        '<b>Correu</b> <i><a href="mailto:%s">%s</a></i>' % (MAIL, MAIL))
    # contact page: drop the phone sticker (email sticker already there)
    html = re.sub(r'\s*<div class="ct-sticker"[^>]*>\s*<strong>📞 Telèfon</strong>.*?</div>', "", html, flags=re.S)

    # legal links out
    html = re.sub(r'\s*<li><a href="/content/2-legal-notice/">[^<]*</a></li>', "", html)
    html = re.sub(r'\s*<li><a href="/content/3-terms-and-conditions-of-use/">[^<]*</a></li>', "", html)
    html = re.sub(r'<ul>\s*</ul>', "", html)

    # single H1: brand wrapper -> div, hero statement -> h1
    html = re.sub(r'<h1 class="cd-bar__brand-wrap">(.*?)</h1>', r'<div class="cd-bar__brand-wrap">\1</div>', html, count=1, flags=re.S)
    if path in ("index.html", "es/index.html"):
        html = re.sub(r'<h2 class="cd-intro__statement"(.*?)</h2>', r'<h1 class="cd-intro__statement"\1</h1>', html, count=1, flags=re.S)

    # contact page: form target + map
    if path == "contacteu-nos/index.html":
        if 'id="cd-activity-contact"' not in html:
            html = html.replace("</body>", ACTIVITY_CONTACT + "</body>", 1)
        html = html.replace("https://formsubmit.co/" + MAIL, "https://formsubmit.co/" + MAIL)
        if "ct-map" not in html:
            html = html.replace('</aside>', MAP_BLOCK + '            </aside>', 1)
        html = html.replace(r"Carrer de la Tècnica, 3, 17178 Les Preses, Girona</span>",
            f'<a href="https://www.google.com/maps/search/?api=1&amp;query={ADDR_Q}" target="_blank" rel="noopener noreferrer">Carrer de la Tècnica, 3, 17178 Les Preses, Girona</a></span>', 1)
    f.write_text(html, encoding="utf-8")
    print("ok", path)

# 3. robots / sitemap / htaccess
bots = ["*", "Googlebot", "Bingbot", "OAI-SearchBot", "Claude-SearchBot", "PerplexityBot"]
(DIST / "robots.txt").write_text("".join(f"User-agent: {b}\nDisallow:\n\n" for b in bots) + f"Sitemap: {BASE}/sitemap.xml\n", encoding="utf-8")
(DIST / "llms.txt").write_text(f"""# Can Diversió
> Parc infantil cobert i espai de festes d'aniversari a Les Preses (Girona). Reserves per correu: {MAIL}.

## Pàgines
- [Inici]({BASE}/): presentació i preguntes freqüents
- [Parc infantil]({BASE}/content/7-planeta-magic/): jocs, paquets d'aniversari i preus
- [Bolera i arcade]({BASE}/content/9-bolera/): sala de jocs, tarifes i sol·licituds de pistes VIP
- [Preus]({BASE}/content/8-preus/): entrades i paquets d'aniversari
- [Qui som]({BASE}/content/6-qui-som/): l'equip, adreça i horaris
- [Contacte i reserves]({BASE}/contacteu-nos/): formulari i mapa

## Dades
- Adreça: Carrer de la Tècnica, 3, 17178 Les Preses, Girona
- Horari: dimarts a divendres laborables 16:00-21:00; dissabte i diumenge 11:00-22:00
""", encoding="utf-8")
sm = ['<?xml version="1.0" encoding="UTF-8"?>',
      '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">']
for canon, *_ in META.values():
    sm.append(f"  <url>\n    <loc>{BASE}{canon}</loc>")
    if canon in ("/", "/es/"):
        sm.extend(
            f'    <xhtml:link rel="alternate" hreflang="{lang}" href="{BASE}{route}"/>'
            for lang, route in HOME_ALTERNATES.items()
        )
    sm.append("  </url>")
sm.append("</urlset>")
(DIST / "sitemap.xml").write_text("\n".join(sm) + "\n", encoding="utf-8")
(DIST / ".htaccess").write_text(f"""# Canonical host: everything goes to https://candiversio.cat (301)
RewriteEngine On
RewriteCond %{{HTTP_HOST}} !^candiversio\\.cat$ [NC,OR]
RewriteCond %{{HTTPS}} !=on
RewriteRule ^ {BASE}%{{REQUEST_URI}} [R=301,L,NE]

# Compression
<IfModule mod_deflate.c>
  AddOutputFilterByType DEFLATE text/html text/css application/javascript text/javascript application/json image/svg+xml application/xml text/plain
</IfModule>

# Browser caching (hashed theme bundles never change; media/fonts change rarely)
<IfModule mod_expires.c>
  ExpiresActive On
  ExpiresByType text/css "access plus 1 year"
  ExpiresByType application/javascript "access plus 1 year"
  ExpiresByType text/javascript "access plus 1 year"
  ExpiresByType font/woff2 "access plus 1 year"
  ExpiresByType font/woff "access plus 1 year"
  ExpiresByType image/webp "access plus 6 months"
  ExpiresByType image/jpeg "access plus 6 months"
  ExpiresByType image/png "access plus 6 months"
  ExpiresByType image/svg+xml "access plus 6 months"
  ExpiresByType video/mp4 "access plus 6 months"
  ExpiresByType text/html "access plus 0 seconds"
</IfModule>
<IfModule mod_headers.c>
  <FilesMatch "\\.(css|js|woff2?|webp|jpe?g|png|svg|mp4)$">
    Header set Cache-Control "public, max-age=15552000"
  </FilesMatch>
</IfModule>

# Removed legal pages
Redirect 301 /content/2-legal-notice/ /
Redirect 301 /content/3-terms-and-conditions-of-use/ /
""", encoding="utf-8")


# ---------------------------------------------------------------------------
# Performance: intro only on the first visit (and not on small screens),
# lighter WebP files, and WebP for <img> tags that are outside a <picture>.
# ---------------------------------------------------------------------------
import subprocess

IMG_DIR = DIST / "themes/can-diversio/assets/img"
ASSET_JS = DIST / "themes/can-diversio/assets/js/cd-intro.js"

# 1. Intro: remember it for good (localStorage) and skip it on phones.
INTRO_OLD_CHECK = "if (!window.sessionStorage.getItem('cdIntroSeen:v1')) {"
INTRO_NEW_CHECK = ("if (window.matchMedia && window.matchMedia('(max-width: 767px)').matches) { return; }\n"
                   "      if (!window.localStorage.getItem('cdIntroSeen:v1')) {")
for page in DIST.rglob("index.html"):
    h = page.read_text(encoding="utf-8")
    if INTRO_OLD_CHECK in h:
        h = h.replace(INTRO_OLD_CHECK, INTRO_NEW_CHECK)
    h = h.replace('muted playsinline preload="auto"', 'muted playsinline preload="none"')
    page.write_text(h, encoding="utf-8")
if ASSET_JS.exists():
    j = ASSET_JS.read_text(encoding="utf-8")
    j = j.replace("window.sessionStorage.setItem(storageKey, '1')", "window.localStorage.setItem(storageKey, '1')")
    ASSET_JS.write_text(j, encoding="utf-8")

# 2. Re-encode the WebP files from their JPG/PNG originals (smaller, same look).
def reencode_webp():
    cwebp = shutil.which("cwebp")
    if not cwebp or not IMG_DIR.is_dir():
        print("cwebp not found: WebP files left as they are")
        return
    saved = 0
    for webp in sorted(IMG_DIR.glob("*.webp")):
        if ".bak." in webp.name:
            continue
        src = next((webp.with_suffix(e) for e in (".jpg", ".png") if webp.with_suffix(e).exists()), None)
        if src is None:
            continue
        tmp = webp.with_suffix(".tmp.webp")
        r = subprocess.run([cwebp, "-quiet", "-q", "74", "-m", "6", str(src), "-o", str(tmp)])
        if r.returncode == 0 and tmp.exists() and tmp.stat().st_size < webp.stat().st_size:
            saved += webp.stat().st_size - tmp.stat().st_size
            tmp.replace(webp)
        else:
            tmp.unlink(missing_ok=True)
    print(f"WebP re-encoded: saved {saved // 1024} KiB")

reencode_webp()

# 3. <img> outside <picture> that still point to JPG/PNG although a WebP exists.
def swap_to_webp(m):
    def one(u):
        local = DIST / u.lstrip("/")
        w = local.with_suffix(".webp")
        return str(Path(u).with_suffix(".webp")) if u.endswith((".jpg", ".png")) and "/assets/img/" in u and w.exists() and "favicon" not in u else u
    tag = m.group(0)
    tag = re.sub(r'(src=")([^"]+)(")', lambda x: x.group(1) + one(x.group(2)) + x.group(3), tag)
    tag = re.sub(r'(srcset=")([^"]+)(")', lambda x: x.group(1) + ", ".join(
        (lambda p: one(p[0]) + (" " + p[1] if len(p) > 1 else ""))(part.strip().split(" ", 1)) for part in x.group(2).split(",")
    ) + x.group(3), tag)
    return tag

for page in DIST.rglob("index.html"):
    h = page.read_text(encoding="utf-8")
    pics = []
    masked = re.sub(r"<picture>.*?</picture>", lambda m: pics.append(m.group(0)) or f"@@PIC{len(pics)-1}@@", h, flags=re.S)
    masked = re.sub(r"<img\b[^>]*>", swap_to_webp, masked)
    h2 = re.sub(r"@@PIC(\d+)@@", lambda m: pics[int(m.group(1))], masked)
    if h2 != h:
        page.write_text(h2, encoding="utf-8")
