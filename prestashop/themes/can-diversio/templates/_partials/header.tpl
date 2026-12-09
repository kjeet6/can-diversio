{**
 * Can Diversió — header
 *
 * Started from hummingbird's templates/_partials/header.tpl; now keeps only its
 * banner block. Adds the one-per-session site intro, a poster-style bar
 * (MENÚ · logo · RESERVA) and the full-screen menu driven by cd-nav.js.
 *}

{* Add the class before first paint. If JavaScript is unavailable, the class is
   never added and the fixed intro cannot obscure the shop. *}
{literal}
<script>
  // Lets CSS keep the language dropdown closed until cd-nav.js is ready.
  document.documentElement.classList.add('cd-nav-js');
  (function () {
    if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) { return; }
    try {
      if (!window.sessionStorage.getItem('cdIntroSeen:v1')) {
        document.documentElement.classList.add('cd-intro-pending');
      }
    } catch (error) {
      document.documentElement.classList.add('cd-intro-pending');
    }
  }());
</script>
{/literal}

<div class="cd-site-intro" data-cd-site-intro role="dialog"
     aria-modal="true" aria-label="Introducció de Can Diversió">
  <video class="cd-site-intro__video" data-cd-intro-video
         width="480" height="480" muted playsinline preload="auto"
         poster="{$urls.child_theme_assets}img/can-diversio-intro-poster.jpg">
    <source src="{$urls.child_theme_assets}video/can-diversio-intro.mp4" type="video/mp4">
  </video>
  <button class="cd-site-intro__skip" type="button" data-cd-intro-skip>
    Omet
  </button>
</div>
<script src="{$urls.child_theme_assets}js/cd-intro.js" defer></script>

{$headerBanner = 'header-banner'}

{capture name="header_banner"}{hook h='displayBanner'}{/capture}
{block name='header_banner'}
  {if !empty($smarty.capture.header_banner)}
    <div class="{$headerBanner}">
      {$smarty.capture.header_banner nofilter}
    </div>
  {/if}
{/block}

{* The parent's top bar (displayNav1/displayNav2) is not rendered: the language
   selector it carried (displayNav2) now sits in the bar, next to RESERVA. *}
{block name='header_nav'}{/block}

{block name='header_bottom'}
  {* ---- Can Diversió: poster-style bar — MENU · logo · RESERVA -------------
     Replaces hummingbird's logo/search/menu/account/cart row. The displayTop
     hook (ps_mainmenu, search, sign-in, cart) is deliberately not rendered:
     navigation lives in the full-screen menu below. *}
  {assign var=cdAssets value=$urls.child_theme_assets}
  <div class="cd-bar" data-cd-bar>
    <button class="cd-bar__word cd-bar__menu" type="button"
            aria-controls="cd-nav" aria-expanded="false" data-cd-nav-open>
      Menú
    </button>

    {if $page.page_name == 'index'}<h1 class="cd-bar__brand-wrap">{/if}
      <a class="cd-bar__brand" href="{$urls.base_url}">
        <img src="{$cdAssets}img/logo-bar-240.webp" width="199" height="240" alt="{$shop.name}">
      </a>
    {if $page.page_name == 'index'}</h1>{/if}

    <div class="cd-bar__right">
      <a class="cd-bar__word cd-bar__book" href="{url entity='contact'}">Reserva</a>
    </div>
  </div>

  {* ---- Full-screen menu ------------------------------------------------- *}
  <div class="cd-nav" id="cd-nav" data-cd-nav role="dialog" aria-modal="true"
       aria-label="Menú principal" aria-hidden="true" inert>
    <div class="cd-nav__waves" aria-hidden="true"></div>

    {* Decorative stickers — the same playful "sticker" layer as the reference,
       drawn from the logo's own motifs: letters, a pin, a ball, a ring, stars. *}
    <div class="cd-nav__stickers" aria-hidden="true">
      <span class="cd-sticker cd-sticker--c">C</span>
      <span class="cd-sticker cd-sticker--d">D</span>
      <svg class="cd-sticker cd-sticker--pin" viewBox="0 0 60 140">
        <path d="M30 4c11 0 15 12 12 26-2 9-5 14-5 19 0 6 14 22 14 49 0 22-9 38-21 38S9 120 9 98c0-27 14-43 14-49 0-5-3-10-5-19C15 16 19 4 30 4z"/>
        <path class="cd-sticker__band" d="M19.5 40h21M18.5 47h23"/>
      </svg>
      <svg class="cd-sticker cd-sticker--ball" viewBox="0 0 100 100">
        <circle cx="50" cy="50" r="44"/>
        <circle class="cd-sticker__hole" cx="40" cy="32" r="6"/>
        <circle class="cd-sticker__hole" cx="58" cy="30" r="6"/>
        <circle class="cd-sticker__hole" cx="50" cy="47" r="6"/>
      </svg>
      <svg class="cd-sticker cd-sticker--ring" viewBox="0 0 100 100">
        <circle cx="50" cy="50" r="40"/>
        <path class="cd-sticker__stripe" d="M50 10a40 40 0 0 1 40 40H72a22 22 0 0 0-22-22zM50 90a40 40 0 0 1-40-40h18a22 22 0 0 0 22 22z"/>
        <circle class="cd-sticker__core" cx="50" cy="50" r="22"/>
      </svg>
      <svg class="cd-sticker cd-sticker--star" viewBox="0 0 100 100">
        <path d="M50 6l13 29 31 3-23 21 7 31-28-16-28 16 7-31L6 38l31-3z"/>
      </svg>
    </div>

    <button class="cd-nav__close" type="button" data-cd-nav-close aria-label="Tanca el menú">
      <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 5l14 14M19 5L5 19"/></svg>
    </button>

    <nav class="cd-nav__inner" aria-label="Principal">
      <ul class="cd-nav__list">
        <li style="--i:0"><a class="cd-nav__link" href="{url entity='cms' id=7}">Parc infantil</a></li>
        <li style="--i:1"><a class="cd-nav__link" href="{url entity='cms' id=9}">Bolera i arcade</a></li>
        <li style="--i:2"><a class="cd-nav__link" href="{url entity='cms' id=6}">Qui som</a></li>
        <li style="--i:3" class="cd-nav__item--contact">
          <a class="cd-nav__link" href="{url entity='contact'}">Contacte</a>
        </li>
        <li style="--i:4"><a class="cd-nav__link" href="{url entity='cms' id=8}">Preus</a></li>
      </ul>
      <a class="cd-nav__instagram" href="https://www.instagram.com/can_diversio/" target="_blank" rel="noopener noreferrer" aria-label="Instagram de Can Diversió (@can_diversio)">
        <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><rect x="2.5" y="2.5" width="19" height="19" rx="5.5" fill="none" stroke="currentColor" stroke-width="2"/><circle cx="12" cy="12" r="4.3" fill="none" stroke="currentColor" stroke-width="2"/><circle cx="17.8" cy="6.4" r="1.3" fill="currentColor"/></svg>
      </a>

    </nav>
  </div>
{/block}
