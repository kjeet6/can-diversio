{extends file=$layout}
{block name='breadcrumb'}{/block}
{block name='content_columns'}
  {block name='left_column'}{/block}
  {block name='content_wrapper'}
    <div id="center-column" class="center-column page cd-bo" data-bo>
      {hook h='displayContentWrapperTop'}
      <div id="content" class="page-content page-content--cms">
        <section class="bo-hero" aria-labelledby="bo-title">
          <canvas class="bo-hero__canvas" data-bo-strike width="320" height="180" aria-hidden="true"></canvas>
          <div class="bo-hero__veil" aria-hidden="true"></div>
          <div class="bo-hero__copy">
            <h1 class="bo-hero__title" id="bo-title">Bolera</h1>
            <p class="bo-hero__sub">Can Diversió · Les Preses</p>
          </div>
          <p class="bo-hero__strike" data-bo-strike-text aria-hidden="true">Strike!</p>
          <a class="bo-hero__down" href="#bo-sala" aria-label="Ves a la informació de la bolera">↓</a>
        </section>

        <section class="bo-split" id="bo-sala" aria-labelledby="bo-sala-title">
          <div class="bo-split__media" aria-hidden="true">
            <img src="{$urls.child_theme_assets}img/ph-bolera.svg" width="320" height="240" alt="" loading="lazy">
          </div>
          <div class="bo-split__text">
            <h2 class="bo-kicker" id="bo-sala-title">Juga a bitlles a Can Diversió</h2>
            <p class="bo-body">
              La bolera de Les Preses obre el <time datetime="2026-12-10">10 de desembre</time>.
              Vine a jugar en família o amb la colla. Escriu-nos per consultar disponibilitat i reservar pista.
            </p>
            <a class="bo-btn" href="{url entity='contact' params=['activitat' => 'bolera']}#cs-form">Consulta i reserves</a>
          </div>
        </section>
      </div>
      {hook h='displayContentWrapperBottom'}
    </div>
  {/block}
  {block name='right_column'}{/block}
{/block}
