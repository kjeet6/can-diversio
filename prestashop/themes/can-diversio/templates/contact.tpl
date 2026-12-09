{**
 * Can Diversió — Contacte. La pàgina estàtica ofereix el telèfon de reserves
 * i el correu de consultes, amb l'adreça i l'horari al costat.
 * Styles: assets/css/cd-contact.css · Behaviour: assets/js/cd-contact.js
 *}
{extends file=$layout}

{block name='breadcrumb'}{/block}

{block name='content_columns'}
  {block name='left_column'}{/block}

  {block name='content_wrapper'}
    {* Which activity did the visitor arrive from? Preselects a tag. *}
    {assign var=cdActivity value=$smarty.get.activitat|default:''}

    <script>document.documentElement.classList.add('cd-js');</script>
    <link rel="stylesheet" href="{$urls.child_theme_assets}css/cd-launch.css">

    <div id="center-column" class="center-column page cd-page cd-ct">
      {hook h="displayContentWrapperTop"}

      <section id="content" class="page-content page-content--contact">

        {* --- shared art --- *}
        <svg class="ct-defs" width="0" height="0" aria-hidden="true" focusable="false">
          <defs>
            <symbol id="ct-envelope" viewBox="0 0 120 84">
              <rect x="3" y="3" width="114" height="78" rx="10" fill="#fff" stroke="#1B0F4A" stroke-width="5"/>
              <path d="M6 10 60 50 114 10" fill="none" stroke="#1B0F4A" stroke-width="5" stroke-linejoin="round"/>
              <circle cx="96" cy="62" r="11" fill="#F25FC6" stroke="#1B0F4A" stroke-width="3"/>
              <path d="M91 61l4 4 6-7" fill="none" stroke="#fff" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
            </symbol>
            <symbol id="ct-plane" viewBox="0 0 120 90">
              <path d="M4 44 116 4 76 86 56 58z" fill="#fff" stroke="#1B0F4A" stroke-width="5" stroke-linejoin="round"/>
              <path d="M116 4 56 58l-6 26 26-26" fill="#E2EBFF" stroke="#1B0F4A" stroke-width="5" stroke-linejoin="round"/>
            </symbol>
            <symbol id="ct-bubble" viewBox="0 0 130 100">
              <path d="M18 4h94c8 0 14 6 14 14v44c0 8-6 14-14 14H52L26 96l4-20H18c-8 0-14-6-14-14V18C4 10 10 4 18 4z" fill="#E9FF70" stroke="#1B0F4A" stroke-width="5" stroke-linejoin="round"/>
              <circle cx="40" cy="40" r="7" fill="#1B0F4A"/><circle cx="65" cy="40" r="7" fill="#1B0F4A"/><circle cx="90" cy="40" r="7" fill="#1B0F4A"/>
            </symbol>
            <symbol id="ct-heart" viewBox="0 0 100 90">
              <path d="M50 84C20 62 4 46 4 28 4 14 15 4 28 4c9 0 17 5 22 13 5-8 13-13 22-13 13 0 24 10 24 24 0 18-16 34-46 56z" fill="#F25FC6" stroke="#1B0F4A" stroke-width="5" stroke-linejoin="round"/>
            </symbol>
          </defs>
        </svg>

        {* ==============================================================
           1. HERO
           ============================================================== *}
        <section class="ct-hero" aria-labelledby="ct-title">
          <div class="ct-hero__floats" aria-hidden="true">
            <svg class="ct-float" style="--x:10%;--y:24%;--w:150;--r:-14deg;--t:5s" viewBox="0 0 120 84"><use href="#ct-envelope"/></svg>
            <svg class="ct-float" style="--x:86%;--y:20%;--w:130;--r:12deg;--t:6s" viewBox="0 0 120 90"><use href="#ct-plane"/></svg>
            <svg class="ct-float" style="--x:8%;--y:74%;--w:130;--r:8deg;--t:6.6s" viewBox="0 0 130 100"><use href="#ct-bubble"/></svg>
            <svg class="ct-float" style="--x:88%;--y:72%;--w:110;--r:-10deg;--t:4.8s" viewBox="0 0 100 90"><use href="#ct-heart"/></svg>
          </div>
          <div class="ct-hero__copy">
            <h1 class="ct-title" id="ct-title"><span>Contacte</span></h1>
            <p class="ct-hero__sub" data-cd-reveal>
              Reserves del parc i festes d’aniversari: truca’ns i t’ajudem a preparar la visita.
            </p>
            <a class="ct-pill" href="#ct-carta">Truca’ns ↓</a>
          </div>
          {* Seam: the sky of the next section rises in as a soft wave. *}
          <svg class="ct-seam ct-seam--sky" viewBox="0 0 1440 120" preserveAspectRatio="none" aria-hidden="true">
            <path d="M0 70Q120 20 240 55T480 60T720 45T960 65T1200 40T1440 60V120H0z"/>
          </svg>
        </section>

        {* ==============================================================
           2. EL VOL (mini) — a short strip; the paper plane loops the route
           ============================================================== *}
        <section class="ct-flight" data-ct-flight aria-labelledby="ct-flight-title">
          <div class="ct-flight__stick">
            <h2 class="ct-flight__title" id="ct-flight-title">Com funciona?</h2>
            {* The sky box: route, stops and plane share its coordinates. *}
            <div class="ct-sky" data-ct-sky>
            <svg class="ct-route" viewBox="0 0 1200 600" preserveAspectRatio="none" aria-hidden="true">
              <path class="ct-route__path" data-ct-path d="M-40 470C140 470 160 180 330 180S520 430 640 430 820 140 960 150 1160 330 1250 260"/>
              <path class="ct-route__done" data-ct-done pathLength="1" d="M-40 470C140 470 160 180 330 180S520 430 640 430 820 140 960 150 1160 330 1250 260"/>
            </svg>
            <ol class="ct-stops">
              <li class="ct-stop" data-ct-stop style="--x:27.5%;--y:30%">
                <span class="ct-stop__n">1</span>
                <strong>Truca’ns</strong>
                <span>Explica'ns què vols celebrar, quin dia i quants sereu.</span>
              </li>
              <li class="ct-stop" data-ct-stop style="--x:53.3%;--y:71.6%">
                <span class="ct-stop__n">2</span>
                <strong>Et responem</strong>
                <span>T’ajudem per telèfon amb la visita o la festa.</span>
              </li>
              <li class="ct-stop" data-ct-stop style="--x:80%;--y:25%">
                <span class="ct-stop__n">3</span>
                <strong>A jugar!</strong>
                <span>Ho deixem tot a punt. Vosaltres només heu de venir.</span>
              </li>
            </ol>
            <div class="ct-plane" data-ct-plane aria-hidden="true">
              <svg viewBox="0 0 120 90"><use href="#ct-plane"/></svg>
            </div>
            </div>
          </div>
          {* Seam: clouds melting into the warm cream of the next block. *}
          <div class="ct-seam ct-seam--clouds" aria-hidden="true"></div>
        </section>

        {* ---------------- XARXES SOCIALS ----------------
           Modelled on moblinks.fr's #social block: giant background lines that
           rise in on scroll, and a signpost whose boards are the links. *}
        <section class="cs-social" id="xarxes" data-cs aria-labelledby="cs-title">
          <div class="cs-bg">
            <h2 class="cs-title" id="cs-title"><span>#Xarxes socials</span></h2>
              <div class="cs-line"><span>La diversió continua</span></div>
              <div class="cs-line"><span>La diversió continua</span></div>
              <div class="cs-line"><span>La diversió continua</span></div>
          </div>
          <div class="cs-post">
            <svg viewBox="0 0 560 520" role="group" aria-label="Enllaços de contacte">
              <defs>
                <linearGradient id="cs-wood" x1="0" y1="0" x2="1" y2="0">
                  <stop offset="0" stop-color="#8A5A2B"/><stop offset=".5" stop-color="#B07A3F"/><stop offset="1" stop-color="#7A4A1F"/>
                </linearGradient>
              </defs>
              <rect x="258" y="0" width="44" height="520" rx="10" fill="#4B2A12"/>
              <rect x="264" y="0" width="32" height="520" rx="8" fill="url(#cs-wood)"/>
              <path d="M274 40v440M286 90v380" stroke="#6B3F1A" stroke-width="2" opacity=".5"/>
              <circle cx="280" cy="14" r="22" fill="#4B2A12"/><circle cx="280" cy="12" r="17" fill="#FFC627"/>
              <g class="cs-sign --fb">
                  <a href="https://www.instagram.com/can_diversio/" class="cs-sign__hit" target="_blank" rel="noopener noreferrer" aria-label="Instagram de Can Diversió">
                    <path transform="translate(110 32)" d="M18 0h300c6 0 11 2 15 6l40 33c4 3 4 9 0 12l-40 33c-4 3-9 6-15 6H18C8 90 0 82 0 72V18C0 8 8 0 18 0z" fill="transparent"/>
                  </a>
                  <g class="cs-sign__board">
                    <path transform="translate(110 32)" d="M18 0h300c6 0 11 2 15 6l40 33c4 3 4 9 0 12l-40 33c-4 3-9 6-15 6H18C8 90 0 82 0 72V18C0 8 8 0 18 0z" fill="#fff"/>
                    <path transform="translate(110 32) translate(7 7) scale(.963 .845)" d="M18 0h300c6 0 11 2 15 6l40 33c4 3 4 9 0 12l-40 33c-4 3-9 6-15 6H18C8 90 0 82 0 72V18C0 8 8 0 18 0z" fill="#C755A5"/>
                    <text x="286" y="82" text-anchor="middle" fill="#fff">Instagram</text>
                    <text x="286" y="104" text-anchor="middle" class="cs-sign__sub" fill="#fff">Segueix-nos</text>
                    <g transform="translate(140 77)"><circle r="22" fill="#fff"/><rect x="-10" y="-10" width="20" height="20" rx="6" fill="none" stroke="#C755A5" stroke-width="3"/><circle r="5" fill="none" stroke="#C755A5" stroke-width="3"/><circle cx="6" cy="-6" r="1.6" fill="#C755A5"/></g>
                  </g>
                </g>
                <g class="cs-sign --mail">
                  <a href="#cs-form" class="cs-sign__hit" aria-label="Truca’ns">
                    <path transform="translate(70 162) scale(-1 1) translate(-380 0)" d="M18 0h300c6 0 11 2 15 6l40 33c4 3 4 9 0 12l-40 33c-4 3-9 6-15 6H18C8 90 0 82 0 72V18C0 8 8 0 18 0z" fill="transparent"/>
                  </a>
                  <g class="cs-sign__board">
                    <path transform="translate(70 162) scale(-1 1) translate(-380 0)" d="M18 0h300c6 0 11 2 15 6l40 33c4 3 4 9 0 12l-40 33c-4 3-9 6-15 6H18C8 90 0 82 0 72V18C0 8 8 0 18 0z" fill="#fff"/>
                    <path transform="translate(70 162) scale(-1 1) translate(-380 0) translate(7 7) scale(.963 .845)" d="M18 0h300c6 0 11 2 15 6l40 33c4 3 4 9 0 12l-40 33c-4 3-9 6-15 6H18C8 90 0 82 0 72V18C0 8 8 0 18 0z" fill="#F7C6E8"/>
                    <text x="274" y="212" text-anchor="middle" fill="#1B0F4A">Truca’ns</text>
                    <text x="274" y="234" text-anchor="middle" class="cs-sign__sub" fill="#1B0F4A">Reserves</text>
                    <g transform="translate(410 207)"><circle r="22" fill="#fff"/><rect x="-12" y="-8" width="24" height="16" rx="3" fill="none" stroke="#C755A5" stroke-width="3"/><path d="M-12-6 0 3 12-6" fill="none" stroke="#C755A5" stroke-width="3"/></g>
                  </g>
                </g>
                <g class="cs-sign --visit">
                  <a href="#cs-info" class="cs-sign__hit" aria-label="Vine a veure'ns">
                    <path transform="translate(110 292)" d="M18 0h300c6 0 11 2 15 6l40 33c4 3 4 9 0 12l-40 33c-4 3-9 6-15 6H18C8 90 0 82 0 72V18C0 8 8 0 18 0z" fill="transparent"/>
                  </a>
                  <g class="cs-sign__board">
                    <path transform="translate(110 292)" d="M18 0h300c6 0 11 2 15 6l40 33c4 3 4 9 0 12l-40 33c-4 3-9 6-15 6H18C8 90 0 82 0 72V18C0 8 8 0 18 0z" fill="#fff"/>
                    <path transform="translate(110 292) translate(7 7) scale(.963 .845)" d="M18 0h300c6 0 11 2 15 6l40 33c4 3 4 9 0 12l-40 33c-4 3-9 6-15 6H18C8 90 0 82 0 72V18C0 8 8 0 18 0z" fill="#E9FF70"/>
                    <text x="304" y="342" text-anchor="middle" fill="#1B0F4A" font-size="30">Vine a veure'ns</text>
                    <text x="304" y="364" text-anchor="middle" class="cs-sign__sub" fill="#1B0F4A">Com arribar-hi</text>
                    <g transform="translate(140 337)"><circle r="22" fill="#fff"/><path d="M0 14C-8 4-10 0-10-5a10 10 0 0 1 20 0c0 5-2 9-10 19z" fill="#0096DA"/><circle cy="-5" r="4" fill="#fff"/></g>
                  </g>
                </g>
            </svg>
          </div>
        </section>

        {* ==============================================================
           4. LA CARTA — the contact form inside a stamped letter
           ============================================================== *}
        <section class="ct-letter-sec" id="ct-carta" aria-labelledby="ct-letter-title">
          <div class="ct-wrap ct-letter-grid">
            <div class="ct-letter" data-cd-reveal>
              <div class="ct-letter__stamp" aria-hidden="true">
                <span>Can</span><span>Diversió</span>
              </div>
              <h2 class="ct-letter__title" id="ct-letter-title">Estimada Can Diversió,</h2>

              <div class="ct-tags" role="group" aria-label="Sobre què ens escrius?">
                <span class="ct-tags__label">Us escric per:</span>
                <button type="button" class="ct-tag{if $cdActivity === 'parc'} is-on{/if}" data-ct-tag="el parc infantil" aria-pressed="{if $cdActivity === 'parc'}true{else}false{/if}">🎠 Parc infantil</button>
                <button type="button" class="ct-tag{if $cdActivity === 'festa'} is-on{/if}" data-ct-tag="una festa d'aniversari" aria-pressed="{if $cdActivity === 'festa'}true{else}false{/if}">🎂 Festes</button>
                <button type="button" class="ct-tag{if $cdActivity === 'bolera'} is-on{/if}" data-ct-tag="la bolera" data-ct-activity="bolera" aria-pressed="{if $cdActivity === 'bolera'}true{else}false{/if}">🎳 Bolera</button>
                <button type="button" class="ct-tag{if $cdActivity === 'arcade'} is-on{/if}" data-ct-tag="la sala de jocs arcade" data-ct-activity="arcade" aria-pressed="{if $cdActivity === 'arcade'}true{else}false{/if}">🕹️ Arcade</button>
              </div>

              <div class="ct-form" id="cs-form">
                <p>Explica’ns què vols fer a Can Diversió. T’escriurem al correu que ens deixis.</p>
                <p class="ct-form__status" id="ct-form-status" role="status" hidden></p>
                <form action="https://formsubmit.co/lespreses26@gmail.com" method="post" accept-charset="UTF-8">
                  <input type="hidden" name="_subject" value="Nova consulta de Can Diversió">
                  <input type="hidden" name="_next" value="https://candiversio.cat/contacteu-nos/?estat=sent#cs-form">
                  <input type="hidden" name="_url" value="https://candiversio.cat/contacteu-nos/">
                  <div class="mb-3"><label class="form-label" for="ct-name">Nom</label><input class="form-control" id="ct-name" name="name" type="text" autocomplete="name" maxlength="100" required></div>
                  <div class="mb-3"><label class="form-label" for="ct-email">Correu electrònic</label><input class="form-control" id="ct-email" name="email" type="email" autocomplete="email" maxlength="254" required></div>
                  <div class="mb-3"><label class="form-label" for="ct-phone">Telèfon (opcional)</label><input class="form-control" id="ct-phone" name="phone" type="tel" autocomplete="tel" maxlength="30"></div>
                  <div class="mb-3"><label class="form-label" for="ct-message">Missatge</label><textarea class="form-control" id="ct-message" name="message" minlength="10" maxlength="5000" required></textarea></div>
                  <div class="ct-form__trap" aria-hidden="true"><label for="ct-site">Lloc web</label><input id="ct-site" name="_honey" tabindex="-1" autocomplete="off"></div>
                  <p class="ct-form__privacy">Enviarem la consulta mitjançant FormSubmit i farem servir les dades només per respondre't.</p>
                  <div class="buttons-wrapper"><button class="btn-primary" type="submit">Envia la consulta</button></div>
                </form>
              </div>
            </div>

            {* On som — beside the letter *}
            <aside class="ct-info" id="cs-info" aria-labelledby="ct-info-title">
              <h2 class="ct-info__title" id="ct-info-title" data-cd-reveal>On som</h2>
              <div class="ct-sticker" style="--c:#BFE6FF;--r:-3deg" data-cd-reveal>
                <strong>📍 Com arribar-hi</strong><span>Carrer de la Tècnica, 3, 17178 Les Preses, Girona</span>
              </div>
              <div class="ct-sticker" style="--c:#E9FF70;--r:2deg;--cd-d:.1s" data-cd-reveal>
                <strong>🕑 Horari</strong><span>Dimarts a divendres laborables: 16:00–21:00 · Dissabte i diumenge: 11:00–22:00</span>
              </div>
              <div class="ct-sticker" style="--c:#F7C6E8;--r:-1.5deg;--cd-d:.2s" data-cd-reveal>
                <strong>📞 Telèfon</strong><span><a href="tel:+34621195398">621 19 53 98</a></span>
              </div>
              <div class="ct-sticker" style="--c:#DCC6FF;--r:1deg;--cd-d:.3s" data-cd-reveal>
                <strong>✉️ Correu</strong><span><a href="mailto:lespreses26@gmail.com">lespreses26@gmail.com</a></span>
              </div>
            </aside>
          </div>
        </section>



      </section>

      {hook h="displayContentWrapperBottom"}
    </div>
  {/block}

  {block name='right_column'}{/block}
{/block}
