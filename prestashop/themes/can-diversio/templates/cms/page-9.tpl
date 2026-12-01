{extends file=$layout}
{block name='breadcrumb'}{/block}
{block name='content_columns'}
  {block name='left_column'}{/block}
  {block name='content_wrapper'}
    <link rel="stylesheet" href="{$urls.child_theme_assets}css/cd-launch.css">
    <div id="center-column" class="center-column page cd-pr"><div id="content" class="page-content page-content--cms">
      <section class="cd-launch cd-launch--hero"><div class="cd-launch__wrap">
        <p class="cd-launch__eyebrow">Can Diversió</p><h1>La bolera arribarà més endavant</h1>
        <p>De moment, t’esperem al parc infantil i a les festes d’aniversari.</p>
        <a class="cd-launch__button" href="{url entity='cms' id=7}">Descobreix el parc infantil</a>
      </div></section>
    </div></div>
  {/block}
  {block name='right_column'}{/block}
{/block}
