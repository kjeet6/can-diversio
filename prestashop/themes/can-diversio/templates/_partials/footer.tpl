{**
 * Can Diversió — footer
 *
 * Replaces hummingbird's templates/_partials/footer.tpl. Styled like the rest
 * of the site (moblinks.fr / bombon.rs spirit): a wave that spills over the
 * last section, the giant 3D wordmark, the same links as the full-screen menu,
 * info stickers and a small legal line. Styles: cd-global.css (Footer).
 *
 * PrestaShop's default footer modules (displayFooter / displayFooterAfter:
 * ps_linklist "Products / Our company", customer account links,
 * ps_contactinfo) are deliberately NOT rendered — they were generic,
 * half-English blocks. Re-add {hook h='displayFooter'} here to bring them back.
 *
 * Hours, address and social link come from the venue's published details.
 *}
{assign var=cdAssets value=$urls.child_theme_assets}

<div class="cd-footer">
  <svg class="cd-footer__wave" viewBox="0 0 1440 90" preserveAspectRatio="none" aria-hidden="true">
    <path d="M0 50Q90 10 180 40T360 40T540 40T720 40T900 40T1080 40T1260 40T1440 30V90H0z"/>
  </svg>

  {* Floating stickers *}
  <div class="cd-footer__stickers" aria-hidden="true">
    <svg class="cd-footer__sticker" style="--x:6%;--y:22%;--w:64px;--r:-14deg;--t:5s" viewBox="0 0 100 100">
      <path d="M50 6c3 0 5 2 6 4l10 20 22 3c6 1 8 8 4 12L76 61l4 22c1 6-5 10-10 7L50 80 30 90c-5 3-11-1-10-7l4-22L8 45c-4-4-2-11 4-12l22-3 10-20c1-2 3-4 6-4z" fill="#FFC627" stroke="#1B0F4A" stroke-width="5" stroke-linejoin="round"/>
    </svg>
    <svg class="cd-footer__sticker" style="--x:92%;--y:18%;--w:70px;--r:10deg;--t:6s" viewBox="0 0 100 100">
      <circle cx="50" cy="50" r="44" fill="#2196E3" stroke="#1B0F4A" stroke-width="5"/>
      <circle cx="40" cy="32" r="6.5" fill="#1B0F4A"/><circle cx="58" cy="29" r="6.5" fill="#1B0F4A"/><circle cx="50" cy="47" r="6.5" fill="#1B0F4A"/>
    </svg>
    <svg class="cd-footer__sticker" style="--x:10%;--y:70%;--w:80px;--r:12deg;--t:6.6s" viewBox="0 0 160 110">
      <path d="M10 66c-8-14 36-34 70-38s76 2 70 16" fill="none" stroke="#1B0F4A" stroke-width="12" stroke-linecap="round"/>
      <path d="M10 66c-8-14 36-34 70-38s76 2 70 16" fill="none" stroke="#E9FF70" stroke-width="6" stroke-linecap="round"/>
      <circle cx="80" cy="55" r="38" fill="#F25FC6" stroke="#1B0F4A" stroke-width="5"/>
    </svg>
    <svg class="cd-footer__sticker" style="--x:90%;--y:72%;--w:58px;--r:-8deg;--t:5.4s" viewBox="0 0 60 140">
      <path d="M30 4c11 0 15 12 12 26-2 9-5 14-5 19 0 6 14 22 14 49 0 22-9 38-21 38S9 120 9 98c0-27 14-43 14-49 0-5-3-10-5-19C15 16 19 4 30 4z" fill="#fff" stroke="#1B0F4A" stroke-width="5"/>
      <path d="M19.6 38.5h20.8M18.6 47h22.8" stroke="#E5304B" stroke-width="5"/>
    </svg>
  </div>

  {block name='footer_main'}
    <div class="cd-footer__body">
      <a class="cd-footer__mark" href="{$urls.base_url}" aria-label="{$shop.name}">
        <span>Can</span><span>Diversió</span>
      </a>
      <p class="cd-footer__tagline">Bolera, arcade, parc infantil i festes d’aniversari.</p>

      <nav class="cd-footer__nav" aria-label="Peu de pàgina">
        <a href="{url entity='cms' id=7}">Parc infantil</a>
        <a href="{url entity='cms' id=9}">Bolera</a>
        <a href="{url entity='cms' id=9}#arcade">Arcade</a>
        <a href="{url entity='cms' id=6}">Qui som</a>
        <a href="{url entity='contact'}">Contacte</a>
        <a href="{url entity='cms' id=8}">Preus</a>
        <a href="https://www.instagram.com/can_diversio/" target="_blank" rel="noopener noreferrer">Instagram ↗</a>
      </nav>

      <div class="cd-footer__info">
        <div class="cd-footer__chip" style="--c:#E9FF70;--r:-2deg">
          <strong>🕑 Horari</strong><span>Dimarts a divendres laborables: 16:00–21:00 · Dissabte i diumenge: 11:00–22:00</span>
        </div>
        <div class="cd-footer__chip" style="--c:#BFE6FF;--r:1.5deg">
          <strong>📍 On som</strong><span>Carrer de la Tècnica, 3, 17178 Les Preses, Girona</span>
        </div>
        <a class="cd-footer__chip" href="mailto:lespreses26@gmail.com" style="--c:#F7C6E8;--r:-1deg">
          <strong>✉️ Consultes</strong><span>lespreses26@gmail.com</span>
        </a>
      </div>

      <a class="cd-footer__cta" href="{url entity='contact'}">Consultes i reserves</a>
    </div>

    <div class="cd-footer__legal">
      <p>&copy; {'Y'|date} {$shop.name}</p>
      <ul>
        <li><a href="{url entity='cms' id=2}">Avís legal</a></li>
        <li><a href="{url entity='cms' id=3}">Condicions d'ús</a></li>
      </ul>
    </div>
  {/block}
</div>
