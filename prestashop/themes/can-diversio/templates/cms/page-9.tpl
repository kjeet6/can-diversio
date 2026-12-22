{extends file=$layout}

{block name='breadcrumb'}{/block}

{block name='content_columns'}
  {block name='left_column'}{/block}

  {block name='content_wrapper'}
    {assign var=cdImg value="`$urls.child_theme_assets`img/"}

    <script>document.documentElement.classList.add('cd-js');</script>

    <div id="center-column" class="center-column page cd-bo" data-bo data-bo-contact="{url entity='contact'}">
      {hook h="displayContentWrapperTop"}

      <div id="content" class="page-content page-content--cms">

        <section class="bo-hero" aria-labelledby="bo-title">
          <canvas class="bo-hero__canvas" data-bo-strike width="320" height="180" aria-hidden="true"></canvas>
          <div class="bo-hero__veil" aria-hidden="true"></div>
          <div class="bo-hero__copy">
            <h1 class="bo-hero__title" id="bo-title">Bolera</h1>
            <p class="bo-hero__sub">&amp; sala de jocs</p>
          </div>
          <p class="bo-hero__strike" data-bo-strike-text aria-hidden="true">Strike!</p>
          <a class="bo-hero__down" href="#bo-headline" aria-label="Ves a la informació de la bolera">↓</a>
        </section>

        <section class="bo-headline" id="bo-headline" aria-label="Bitlles i jocs d'arcade">
          <p class="bo-mark">Can Diversió</p>
          <p class="bo-big">
            <span class="bo-big__line" data-bo-focus>Bitlles</span>
            <span class="bo-big__line bo-big__line--in" data-bo-focus>+ jocs</span>
            <span class="bo-big__tile" aria-hidden="true">
              <i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i>
            </span>
            <span class="bo-big__line bo-big__line--mid" data-bo-focus>d'arcade</span>
          </p>
        </section>

        <section class="bo-split" aria-labelledby="bo-sala-title">
          <div class="bo-split__media" data-cd-reveal>
            <img src="{$cdImg}ph-bolera.svg" width="320" height="240" alt="" loading="lazy">
            <span class="bo-pending" aria-hidden="true">Il·lustració</span>
          </div>
          <div class="bo-split__text" data-cd-reveal>
            <h2 class="bo-kicker" id="bo-sala-title">La sala<br>de la bolera</h2>
            <p class="bo-body">
              Obrim el <time datetime="2026-12-10">10 de desembre</time>.
              Set pistes per jugar en família o amb la colla, dues pistes VIP per a les
              ocasions especials i un bar per fer una pausa entre partida i partida.
              Tot sota el mateix sostre, al costat de la sala de jocs d'arcade.
            </p>
            <dl class="bo-stats">
              <div><dt data-bo-count="7">0</dt><dd>Pistes</dd></div>
              <div><dt data-bo-count="2">0</dt><dd>Pistes VIP</dd></div>
              <div><dt data-bo-count="1">0</dt><dd>Sala de bar</dd></div>
            </dl>
            <p class="bo-more"><a href="{url entity='contact' params=['activitat' => 'bolera']}#cs-form">Consulta i reserves →</a></p>
          </div>
        </section>

        <section class="bo-arcade" id="arcade" aria-labelledby="bo-arcade-title">
          <header class="bo-sechead" data-cd-reveal>
            <h2 id="bo-arcade-title">Sala de jocs arcade</h2>
            <p>Recreatives per jugar en família o amb la colla, al costat de les pistes de bitlles.</p>
          </header>
          <div class="bo-split">
            <div class="bo-split__media" aria-hidden="true">
              <img src="{$cdImg}ph-arcade.svg" width="320" height="240" alt="" loading="lazy">
            </div>
            <div class="bo-split__text">
              <h3 class="bo-kicker">Vine a fer-hi una partida</h3>
              <p class="bo-body">Tens algun joc al cap o vols saber com funciona la sala? Escriu-nos.</p>
              <a class="bo-btn" href="{url entity='contact' params=['activitat' => 'arcade']}#cs-form">Consulta sobre l’arcade</a>
            </div>
          </div>
        </section>

        <section class="bo-prices" id="preus-bolera" aria-labelledby="bo-prices-title">
          <header class="bo-sechead" data-cd-reveal>
            <h2 id="bo-prices-title">Preus de la bolera i l’arcade</h2>
            <p>Oferta d'obertura de la bolera.</p>
          </header>
          <div class="bo-prices__cols">
            <div class="bo-pricelist">
              <h3 id="bo-price-days-0">Dimarts a dijous</h3>
              <h4>Pista</h4>
              <ul aria-labelledby="bo-price-days-0">
                <li><span>1 partida</span><i aria-hidden="true"></i><b>4,50 €</b></li>
                <li><span>2 partides</span><i aria-hidden="true"></i><b>11,50 €</b></li>
              </ul>
              <p>1 partida: +1 € de sabates. 2 partides: una beguda (refresc o cervesa) i sabates incloses.</p>
              <h4>Zona VIP</h4>
              <ul aria-labelledby="bo-price-days-0">
                <li><span>1 partida</span><i aria-hidden="true"></i><b>5,90 €</b></li>
                <li><span>2 partides</span><i aria-hidden="true"></i><b>16,50 €</b></li>
              </ul>
              <p>1 partida: +1 € de sabates. 2 partides: Beguda, bossa de patates i sabates incloses.</p>
            </div>
            <div class="bo-pricelist">
              <h3 id="bo-price-days-1">Divendres a diumenge</h3>
              <h4>Pista</h4>
              <ul aria-labelledby="bo-price-days-1">
                <li><span>1 partida</span><i aria-hidden="true"></i><b>5,90 €</b></li>
                <li><span>2 partides</span><i aria-hidden="true"></i><b>12,90 €</b></li>
              </ul>
              <p>1 partida: +1 € de sabates. 2 partides: una beguda (refresc o cervesa) i sabates incloses.</p>
              <h4>Zona VIP</h4>
              <ul aria-labelledby="bo-price-days-1">
                <li><span>1 partida</span><i aria-hidden="true"></i><b>7,90 €</b></li>
                <li><span>2 partides</span><i aria-hidden="true"></i><b>19,50 €</b></li>
              </ul>
              <p>1 partida: +1 € de sabates. 2 partides: Una beguda (refresc o cervesa) i sabates incloses.</p>
            </div>
          </div>
          <p class="bo-more"><a href="{url entity='contact' params=['activitat' => 'bolera']}#cs-form">Consultes i reserves de la bolera →</a></p>
          <p class="bo-more"><a href="{url entity='contact' params=['activitat' => 'arcade']}#cs-form">Tarifes de l’arcade →</a></p>
        </section>

        <section class="bo-gallery" data-bo-gallery aria-label="Il·lustracions de la bolera i la sala de jocs">
          <div class="bo-gallery__stick">
            <p class="bo-mark">Can Diversió</p>
            <div class="bo-frames">
              <figure class="bo-frame" style="--i:0"><img src="{$cdImg}ph-bolera.svg" alt="" loading="lazy"></figure>
              <figure class="bo-frame" style="--i:1"><img src="{$cdImg}ph-arcade.svg" alt="" loading="lazy"></figure>
              <figure class="bo-frame" style="--i:2"><img src="{$cdImg}ph-bolera.svg" alt="" loading="lazy"></figure>
              <figure class="bo-frame" style="--i:3"><img src="{$cdImg}ph-arcade.svg" alt="" loading="lazy"></figure>
            </div>
            <span class="bo-pending bo-gallery__pending">Il·lustracions</span>
          </div>
        </section>

        <section class="bo-vip" id="bo-vip" aria-labelledby="bo-vip-title">
          <header class="bo-sechead bo-sechead--light" data-cd-reveal>
            <h2 id="bo-vip-title">Reserva una pista VIP</h2>
            <p>Indica la pista, el dia i l’hora que prefereixes. Et confirmarem la disponibilitat per correu.</p>
          </header>

          <form class="bo-vip__form" data-bo-vip novalidate>
            <fieldset class="bo-lanes" data-cd-reveal>
              <legend>Tria la pista</legend>
              <label class="bo-lane">
                <input type="radio" name="bo-lane" value="VIP 1" checked>
                <span><b>VIP 1</b><i class="bo-lane__art" aria-hidden="true"></i>Fins a 8 jugadors</span>
              </label>
              <label class="bo-lane">
                <input type="radio" name="bo-lane" value="VIP 2">
                <span><b>VIP 2</b><i class="bo-lane__art" aria-hidden="true"></i>Fins a 8 jugadors</span>
              </label>
            </fieldset>

            <div class="bo-vip__fields" data-cd-reveal>
              <label class="bo-field">
                <span>Dia</span>
                <input type="date" name="bo-day" data-bo-day required>
              </label>
              <div class="bo-field">
                <span>Hora preferida</span>
                <div class="bo-slots">
                  <label><input type="radio" name="bo-slot" value="17:00"><b>17:00</b></label>
                  <label><input type="radio" name="bo-slot" value="18:00" checked><b>18:00</b></label>
                  <label><input type="radio" name="bo-slot" value="19:00"><b>19:00</b></label>
                  <label><input type="radio" name="bo-slot" value="20:00"><b>20:00</b></label>
                  <label><input type="radio" name="bo-slot" value="21:00"><b>21:00</b></label>
                </div>
              </div>
              <div class="bo-field">
                <span>Jugadors</span>
                <div class="bo-stepper">
                  <button type="button" data-bo-step="-1" aria-label="Un jugador menys">−</button>
                  <output data-bo-players>4</output>
                  <button type="button" data-bo-step="1" aria-label="Un jugador més">+</button>
                </div>
              </div>
              <label class="bo-check">
                <input type="checkbox" name="bo-bar" data-bo-bar>
                <span>Vull informació sobre el pack de bar</span>
              </label>
            </div>

            <aside class="bo-vip__sum" data-cd-reveal aria-live="polite">
              <p class="bo-vip__label">Resum</p>
              <p class="bo-vip__line" data-bo-sum>VIP 1 · 18:00 · 4 jugadors</p>
              <p class="bo-vip__day" data-bo-sum-day>Tria un dia</p>
              <button class="bo-btn" type="submit">Prepara la sol·licitud →</button>
              <p class="bo-vip__note">Revisa la sol·licitud al formulari de contacte i envia-la al nostre equip.</p>
            </aside>
          </form>
        </section>

      </div>

      {hook h="displayContentWrapperBottom"}
    </div>
  {/block}

  {block name='right_column'}{/block}
{/block}
