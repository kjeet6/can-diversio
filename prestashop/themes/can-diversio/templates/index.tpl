{**
 * Can Diversió — home page
 *
 * Overrides hummingbird's templates/index.tpl. The parent's `displayHome` hook
 * is intentionally not rendered here: the home is a designed landing page, not
 * a product grid. The modules hooked to displayHome stay installed and hooked,
 * so nothing is uninstalled and nothing else in the shop changes — re-add
 * {$HOOK_HOME nofilter} at the bottom of the page if you ever want them back.
 *
 * All media referenced below is produced by tools/build-media.sh from the
 * originals in img/. Re-run that script after adding new originals.
 *
 * Most copy is in Catalan. Primary calls to action also support Spanish. Search for
 * `cd-pending` to find every element still waiting for real content.
 *}
{extends file=$layout}

{block name='breadcrumb'}{/block}

{block name='content_columns'}
  {block name='left_column'}{/block}

  {block name='content_wrapper'}
    {assign var=cdAssets value=$urls.child_theme_assets}
    {assign var=cdImg value="`$cdAssets`img/"}
    {assign var=cdVideo value="`$cdAssets`video/"}
    {assign var=cdBook value={url entity='contact'}}

    {* Set before first paint so reveal-on-scroll elements never flash in and
       back out. Without JS this class is absent and everything stays visible. *}
    <script>document.documentElement.classList.add('cd-js');</script>

    <div id="center-column" class="center-column page cd-home">
      {hook h="displayContentWrapperTop"}

      {block name='content'}
        <div id="content" class="page-content page-content--home">

          {* ================================================================
             1. HERO
             ================================================================ *}
          <section class="cd-hero" aria-label="Benvinguts a Can Diversió" data-cd-warp="{url entity='cms' id=7}"
                   style="background:linear-gradient(180deg, #2576b7 0%, #4d9ed4 48%, #a4d9f3 100%)">
            {* Broader, softer layers repeat the logo silhouette without overpowering it. *}
            <style>{literal}
              .cd-hero__contour {
                position: absolute;
                top: 50%; left: 50%;
                width: min(58vw, 42svh, 340px);
                aspect-ratio: 480 / 580;
                background: linear-gradient(180deg, var(--cd-top), var(--cd-bottom));
                -webkit-mask: var(--cd-logo-mask) center / contain no-repeat;
                mask: var(--cd-logo-mask) center / contain no-repeat;
                transform: translate(-50%, -50%) scale(var(--cd-scale));
              }
            {/literal}</style>
            <div class="cd-hero__contours" aria-hidden="true"
                 style="position:absolute;z-index:0;inset:0;pointer-events:none;filter:blur(4px);opacity:.72;--cd-logo-mask:url('{$cdImg}logo-hero-480.webp')">
              <span class="cd-hero__contour" style="--cd-scale:4.15;--cd-top:#4b91c5;--cd-bottom:#9ed2ec"></span>
              <span class="cd-hero__contour" style="--cd-scale:3.35;--cd-top:#4389bf;--cd-bottom:#92c9e7"></span>
              <span class="cd-hero__contour" style="--cd-scale:2.60;--cd-top:#397eb7;--cd-bottom:#83bee0"></span>
              <span class="cd-hero__contour" style="--cd-scale:1.88;--cd-top:#2d72ad;--cd-bottom:#70b0d7"></span>
              <span class="cd-hero__contour" style="--cd-scale:1.20;--cd-top:#2165a3;--cd-bottom:#5da2ce"></span>
            </div>

            {* A thin white silhouette frames the original logo artwork. *}
            <div class="cd-hero__mark" style="position:relative;z-index:1">
              <span class="cd-hero__logo"
                    style="display:block;position:relative;flex:none;width:min(58vw, 42svh, 340px);aspect-ratio:480 / 580;background:none;-webkit-mask:none;mask:none;filter:drop-shadow(0 16px 22px rgba(7, 47, 82, .35))">
                <span class="cd-hero__logo-outline" aria-hidden="true"
                      style="position:absolute;inset:0;background:#fff;transform:scale(1.012);-webkit-mask:url('{$cdImg}logo-hero-480.webp') center / contain no-repeat;mask:url('{$cdImg}logo-hero-480.webp') center / contain no-repeat"></span>
                <span class="cd-hero__logo-fill" aria-hidden="true"
                      style="position:absolute;inset:0;background:#fff;-webkit-mask:url('{$cdImg}logo-hero-480.webp') center / contain no-repeat;mask:url('{$cdImg}logo-hero-480.webp') center / contain no-repeat"></span>
                <img class="cd-hero__logo-art" src="{$cdImg}logo-hero-480.webp"
                     width="480" height="580" alt="Logo de Can Diversió" decoding="async" fetchpriority="high"
                     style="position:absolute;left:50%;top:50%;display:block;width:98%;height:auto;max-width:none;transform:translate(-50%, -50%);filter:drop-shadow(0 6px 8px rgba(7, 47, 82, .3))">
              </span>
            </div>

            {* DESCOBREIX opens the full-screen menu; scrolling down instead warps
               you into the Parc infantil page (cd-home.js, data-cd-warp). *}
            <button class="cd-hero__cta" type="button" data-cd-nav-open
                    aria-controls="cd-nav" aria-expanded="false">Descobreix</button>
          </section>


          {* ================================================================
             2. INTRO
             ================================================================ *}
          <section class="cd-intro" id="cd-intro" aria-labelledby="cd-intro-title">
            <div class="cd-intro__rail" data-cd-words>
              <div class="cd-intro__sticky">
                <div class="cd-wrap">
                  <h2 class="cd-intro__statement" id="cd-intro-title"><span class="cd-w">Un</span>
                    <span class="cd-w">lloc.</span><br><span class="cd-w cd-w--accent">Mil</span>
                    <span class="cd-w cd-w--accent">maneres</span> <span class="cd-w">de</span>
                    <span class="cd-w">passar-ho</span> <span class="cd-w">bé.</span></h2>
                  <p class="cd-intro__note">Un espai per jugar, celebrar i passar-ho bé en família.</p>
                </div>
              </div>
            </div>
          </section>

          <section class="cd-act cd-act--bolera" id="cd-bolera" data-cd-progress aria-labelledby="cd-bolera-title">
            <div class="cd-wrap">
              <div class="cd-act__grid">
                <div class="cd-act__media" data-cd-reveal>
                  <div class="cd-ph cd-ph--bolera" aria-hidden="true">
                    <img class="cd-ph__art" src="{$cdImg}ph-bolera.svg" width="320" height="240" alt="" loading="lazy">
                  </div>
                </div>
                <div class="cd-act__body">
                  <span class="cd-eyebrow" data-cd-reveal>Bolera</span>
                  <h2 id="cd-bolera-title" data-cd-reveal style="--cd-d:.06s">Que comenci la partida</h2>
                  <p class="cd-lead" data-cd-reveal style="--cd-d:.12s">Vine a jugar a bitlles a Les Preses amb la família o la colla.</p>
                  <div class="cd-actions" data-cd-reveal style="--cd-d:.18s">
                    <a class="cd-btn" href="{url entity='cms' id=9}">{if $language.iso_code == 'es'}Descubre la bolera{else}Descobreix la bolera{/if}</a>
                  </div>
                </div>
              </div>
            </div>
          </section>

          {* ================================================================
             4. PARC INFANTIL
             ================================================================ *}
          <section class="cd-act cd-act--parc cd-act--flip" data-cd-progress aria-labelledby="cd-parc-title">
            <div class="cd-wrap">
              <div class="cd-act__grid">
                <div class="cd-act__media" data-cd-reveal>
                  <div class="cd-parc-stack">
                    <div class="cd-parc-stack__main">
                      <figure>
                        <picture>
                          <source type="image/webp"
                                  srcset="{$cdImg}parc-boles-480.webp 480w, {$cdImg}parc-boles-720.webp 720w"
                                  sizes="(min-width: 992px) 46vw, 92vw">
                          <img src="{$cdImg}parc-boles-720.jpg"
                               srcset="{$cdImg}parc-boles-480.jpg 480w, {$cdImg}parc-boles-720.jpg 720w"
                               sizes="(min-width: 992px) 46vw, 92vw"
                               width="720" height="490" loading="lazy" decoding="async"
                               alt="Vista panoràmica del parc infantil de Can Diversió">
                        </picture>
                      </figure>
                    </div>

                    <div class="cd-parc-stack__side" data-cd-parallax="26">
                      <figure>
                        <img src="{$cdImg}parc-still-1-464.jpg"
                             width="464" height="832" loading="lazy" decoding="async"
                             alt="Tobogans i zona de joc del parc infantil">
                      </figure>
                    </div>

                    <div class="cd-parc-stack__side" data-cd-parallax="-26">
                      <figure>
                        <img src="{$cdImg}parc-still-2-464.jpg"
                             width="464" height="832" loading="lazy" decoding="async"
                             alt="Tobogans de Can Diversió vistos des del parc">
                      </figure>
                    </div>
                  </div>
                </div>

                <div class="cd-act__body">
                  <span class="cd-eyebrow" data-cd-reveal>Parc infantil</span>
                  <h2 id="cd-parc-title" data-cd-reveal style="--cd-d:.06s">Un món fet per jugar</h2>
                  <p class="cd-lead" data-cd-reveal style="--cd-d:.12s">
                    Tobogans, piscina de boles i inflables gegants en un espai interior.
                    Ells corren, salten i s'hi perden; vosaltres els veieu des de la taula del costat.
                  </p>
                  <div class="cd-actions" data-cd-reveal style="--cd-d:.18s">
                    <a class="cd-btn" href="{url entity='contact' params=['activitat' => 'parc']}">{if $language.iso_code == 'es'}Descubre el parque{else}Descobreix el parc{/if}</a>
                  </div>
                </div>
              </div>
            </div>
          </section>

          <section class="cd-act cd-act--arcade" id="cd-arcade" data-cd-progress aria-labelledby="cd-arcade-title">
            <div class="cd-wrap">
              <div class="cd-act__grid">
                <div class="cd-act__body">
                  <span class="cd-eyebrow" data-cd-reveal>Arcade</span>
                  <h2 id="cd-arcade-title" data-cd-reveal>Preparat per <span class="cd-neon">jugar</span>?</h2>
                  <p class="cd-lead" data-cd-reveal>Recreatives i partides amb la família o la colla, al costat de la bolera.</p>
                  <div class="cd-actions" data-cd-reveal>
                    <a class="cd-btn" href="{url entity='cms' id=9}#arcade">{if $language.iso_code == 'es'}Descubre la zona arcade{else}Descobreix l’arcade{/if}</a>
                  </div>
                </div>
                <div class="cd-act__media" data-cd-reveal>
                  <div class="cd-ph cd-ph--arcade" aria-hidden="true">
                    <img class="cd-ph__art" src="{$cdImg}ph-arcade.svg" width="320" height="240" alt="" loading="lazy">
                  </div>
                </div>
              </div>
            </div>
          </section>

          {* ================================================================
             6. FESTES I ANIVERSARIS
             ================================================================ *}
          <section class="cd-act cd-act--festes" data-cd-progress aria-labelledby="cd-festes-title">
            <div class="cd-wrap">
              <div class="cd-act__grid">
                <div class="cd-act__media" data-cd-reveal>
                  <div class="cd-festes-media">
                    <figure class="cd-festes-media__tall">
                      <picture>
                        <source type="image/webp"
                                srcset="{$cdImg}festes-taula-480.webp 480w,
                                        {$cdImg}festes-taula-720.webp 720w,
                                        {$cdImg}festes-taula-1000.webp 1000w"
                                sizes="(min-width: 992px) 28vw, 55vw">
                        <img src="{$cdImg}festes-taula-720.jpg"
                             srcset="{$cdImg}festes-taula-480.jpg 480w,
                                     {$cdImg}festes-taula-720.jpg 720w,
                                     {$cdImg}festes-taula-1000.jpg 1000w"
                             sizes="(min-width: 992px) 28vw, 55vw"
                             width="720" height="960" loading="lazy" decoding="async"
                             alt="Nens amb gorros de festa berenant a la sala d'aniversaris">
                      </picture>
                    </figure>

                    <figure class="cd-festes-media__wide" data-cd-parallax="30">
                      <picture>
                        <source type="image/webp"
                                srcset="{$cdImg}festes-sala-480.webp 480w, {$cdImg}festes-sala-720.webp 720w"
                                sizes="(min-width: 992px) 18vw, 37vw">
                        <img src="{$cdImg}festes-sala-720.jpg"
                             srcset="{$cdImg}festes-sala-480.jpg 480w, {$cdImg}festes-sala-720.jpg 720w"
                             sizes="(min-width: 992px) 18vw, 37vw"
                             width="720" height="536" loading="lazy" decoding="async"
                             alt="Sala de festes amb les taules parades">
                      </picture>
                    </figure>
                  </div>
                </div>

                <div class="cd-act__body">
                  <span class="cd-eyebrow" data-cd-reveal>Festes i aniversaris</span>
                  <h2 id="cd-festes-title" data-cd-reveal style="--cd-d:.06s">El seu dia.<br>Una gran aventura.</h2>
                  <p class="cd-lead" data-cd-reveal style="--cd-d:.12s">
                    A Can Diversió celebrem aniversaris i festes infantils.
                    Expliqueu-nos què teniu al cap i ho preparem amb vosaltres.
                  </p>

                  <ul class="cd-facts" data-cd-reveal style="--cd-d:.18s">
                    <li><strong>Sala</strong><span>Un espai propi per al grup.</span></li>
                    <li><strong>Taules</strong><span>Parades abans que arribeu.</span></li>
                    <li><strong>Joc</strong><span>El parc, abans o després de bufar.</span></li>
                  </ul>

                  <div class="cd-actions" data-cd-reveal style="--cd-d:.24s">
                    <a class="cd-btn" href="{url entity='contact' params=['activitat' => 'festa']}">{if $language.iso_code == 'es'}Organiza su fiesta{else}Organitza la seva festa{/if}</a>
                  </div>
                </div>
              </div>
            </div>
          </section>

          {* ================================================================
             7. GALERIA
             Vertical scroll drives the horizontal track on desktop; on phones,
             tablets, without JS and with reduced motion it is a plain
             swipeable, snapping strip.
             ================================================================ *}
          <section class="cd-gallery" aria-labelledby="cd-gallery-title">
            <div class="cd-gallery__head">
              <div class="cd-wrap">
                <span class="cd-eyebrow" data-cd-reveal>Can Diversió</span>
                <h2 id="cd-gallery-title" data-cd-reveal style="--cd-d:.06s">Un tomb per dins</h2>
                <p class="cd-lead" data-cd-reveal style="--cd-d:.12s">Fotografies reals del centre.</p>
              </div>
            </div>

            <div class="cd-gallery__rail" data-cd-gallery>
              <div class="cd-gallery__viewport">
                <div class="cd-gallery__track">

                  <figure class="cd-gallery__item">
                    <picture>
                      <source type="image/webp"
                              srcset="{$cdImg}parc-boles-480.webp 480w, {$cdImg}parc-boles-720.webp 720w"
                              sizes="(min-width: 992px) 34vw, 70vw">
                      <img src="{$cdImg}parc-boles-720.jpg" width="720" height="490"
                           loading="lazy" decoding="async" alt="Vista panoràmica del parc infantil">
                    </picture>
                    <figcaption>El parc infantil</figcaption>
                  </figure>

                  <figure class="cd-gallery__item">
                    <img src="{$cdImg}parc-still-1-464.jpg" width="464" height="832"
                         loading="lazy" decoding="async" alt="Tobogans i zona de joc">
                    <figcaption>Tobogans</figcaption>
                  </figure>

                  <figure class="cd-gallery__item">
                    <picture>
                      <source type="image/webp"
                              srcset="{$cdImg}festes-taula-480.webp 480w, {$cdImg}festes-taula-720.webp 720w"
                              sizes="(min-width: 992px) 34vw, 70vw">
                      <img src="{$cdImg}festes-taula-720.jpg" width="720" height="960"
                           loading="lazy" decoding="async" alt="Berenar d'aniversari">
                    </picture>
                    <figcaption>Aniversaris</figcaption>
                  </figure>

                  <figure class="cd-gallery__item">
                    <picture>
                      <source type="image/webp"
                              srcset="{$cdImg}parc-jungla-480.webp 480w, {$cdImg}parc-jungla-720.webp 720w"
                              sizes="(min-width: 992px) 34vw, 70vw">
                      <img src="{$cdImg}parc-jungla-720.jpg" width="720" height="406"
                           loading="lazy" decoding="async" alt="Vista del parc infantil de Can Diversió">
                    </picture>
                    <figcaption>Espai per jugar</figcaption>
                  </figure>

                  <figure class="cd-gallery__item">
                    <img src="{$cdImg}parc-still-2-464.jpg" width="464" height="832"
                         loading="lazy" decoding="async" alt="Tobogans i piscina de boles del parc">
                    <figcaption>Tobogans</figcaption>
                  </figure>

                  <figure class="cd-gallery__item">
                    <picture>
                      <source type="image/webp"
                              srcset="{$cdImg}festes-sala-480.webp 480w, {$cdImg}festes-sala-720.webp 720w"
                              sizes="(min-width: 992px) 34vw, 70vw">
                      <img src="{$cdImg}festes-sala-720.jpg" width="720" height="536"
                           loading="lazy" decoding="async" alt="Sala de festes amb les taules parades">
                    </picture>
                    <figcaption>Sala de festes</figcaption>
                  </figure>

                  <figure class="cd-gallery__item">
                    <picture>
                      <source type="image/webp"
                              srcset="{$cdImg}entrada-480.webp 480w, {$cdImg}entrada-700.webp 700w"
                              sizes="(min-width: 992px) 34vw, 70vw">
                      <img src="{$cdImg}entrada-700.jpg" width="700" height="526"
                           loading="lazy" decoding="async" alt="L'entrada del centre al capvespre">
                    </picture>
                    <figcaption>L'entrada</figcaption>
                  </figure>

                </div>
              </div>
            </div>
          </section>

          {* ================================================================
             8. RESERVA
             ================================================================ *}
          <section class="cd-book" id="cd-reserva" aria-labelledby="cd-book-title">
            <div class="cd-wrap">
              <img class="cd-book__logo" src="{$cdImg}logo-256.png"
                   srcset="{$cdImg}logo-256.png 256w, {$cdImg}logo-512.png 512w"
                   sizes="132px" width="256" height="310"
                   loading="lazy" decoding="async" alt="Can Diversió" data-cd-reveal>

              <h2 id="cd-book-title" data-cd-reveal style="--cd-d:.06s">Preparats per passar-ho bé?</h2>

              <p class="cd-lead" data-cd-reveal style="--cd-d:.12s">
                Escriviu-nos i ho deixem tot a punt. Parc infantil o festa d’aniversari: digueu-nos el dia i ens encarreguem de la resta.
              </p>

              <div class="cd-actions" data-cd-reveal style="--cd-d:.18s">
                <a class="cd-btn cd-btn--lg" href="{$cdBook}">{if $language.iso_code == 'es'}Reserva ahora{else}Reserva ara{/if}</a>
              </div>

              <ul class="cd-quick" data-cd-reveal style="--cd-d:.24s">
                <li>
                  <a href="{url entity='contact' params=['activitat' => 'parc']}">
                    <span>Parc infantil</span><span class="cd-quick__arrow" aria-hidden="true">→</span>
                  </a>
                </li>
                <li>
                  <a href="{url entity='contact' params=['activitat' => 'festa']}">
                    <span>Festes</span><span class="cd-quick__arrow" aria-hidden="true">→</span>
                  </a>
                </li>
              </ul>
            </div>
          </section>

        </div>
      {/block}

      {hook h="displayContentWrapperBottom"}
    </div>

    {* Phone-only booking shortcut; slides in once the hero is off screen. *}
    <div class="cd-sticky-cta" data-cd-sticky-cta>
      <span class="cd-sticky-cta__label">Voleu venir a jugar?</span>
      <a class="cd-btn" href="{$cdBook}">{if $language.iso_code == 'es'}Reserva ahora{else}Reserva ara{/if}</a>
    </div>
  {/block}

  {block name='right_column'}{/block}
{/block}
