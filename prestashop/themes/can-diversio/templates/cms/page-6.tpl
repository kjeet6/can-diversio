{**
 * Can Diversió — QUI SOM (CMS page id 6)
 *
 * Resolved ahead of cms/page.tpl by TemplateFinder (classes/TemplateFinder.php).
 * Modelled on moblinks.fr/about-us (big title on a flat colour, short manifesto,
 * wavy footer with stickers) and extended with three playful sections:
 *
 *   1. HERO      "Qui som" + manifesto, chibi mascots floating around
 *   2. NIVELL 1  a retro pixel platformer driven by scroll: our hero runs,
 *                jumps the star blocks, collects coins; signs = activities
 *   3. VALORS    anime/chibi mascots with speed lines and sparkles
 *   4. FINAL     wave + stickers + call to action
 *
 * ALL CHARACTERS ARE ORIGINAL designs for Can Diversió (no third-party
 * characters). Styles: assets/css/cd-quisom.css · JS: assets/js/cd-quisom.js
 *
 * Facts the shop has not supplied (address, hours, phone) stay marked
 * `cd-pending`. $cms.content from the back office is still rendered at the end.
 *}
{extends file=$layout}

{block name='breadcrumb'}{/block}

{block name='content_columns'}
  {block name='left_column'}{/block}

  {block name='content_wrapper'}
    {assign var=cdBook value={url entity='contact'}}

    <script>document.documentElement.classList.add('cd-js');</script>

    <div id="center-column" class="center-column page cd-qs">
      {hook h="displayContentWrapperTop"}

      <div id="content" class="page-content page-content--cms">

        <svg class="qs-defs" width="0" height="0" aria-hidden="true" focusable="false">
          <defs>
            <radialGradient id="qs-g-gold" cx=".35" cy=".3" r=".85"><stop offset="0" stop-color="#FFF3C0"/><stop offset=".55" stop-color="#FFC627"/><stop offset="1" stop-color="#E0A100"/></radialGradient>
            <radialGradient id="qs-g-pink" cx=".35" cy=".3" r=".85"><stop offset="0" stop-color="#FFC4EC"/><stop offset=".55" stop-color="#F25FC6"/><stop offset="1" stop-color="#B4428F"/></radialGradient>
            <radialGradient id="qs-g-blue" cx=".35" cy=".3" r=".85"><stop offset="0" stop-color="#B8E6FF"/><stop offset=".55" stop-color="#2196E3"/><stop offset="1" stop-color="#0A5D9B"/></radialGradient>
            <radialGradient id="qs-g-cloud" cx=".4" cy=".3" r=".9"><stop offset="0" stop-color="#fff"/><stop offset="1" stop-color="#DCD2F5"/></radialGradient>
            <symbol id="qs-hero-a" viewBox="0 0 16 16" shape-rendering="crispEdges"><rect x="5" y="1" width="5" height="1" fill="#1B0F4A"/><rect x="4" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="5" y="2" width="5" height="1" fill="#0096DA"/><rect x="10" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="3" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="3" width="2" height="1" fill="#0096DA"/><rect x="6" y="3" width="1" height="1" fill="#FFC627"/><rect x="7" y="3" width="4" height="1" fill="#0096DA"/><rect x="11" y="3" width="3" height="1" fill="#1B0F4A"/><rect x="3" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="4" width="10" height="1" fill="#5FC4F5"/><rect x="14" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="5" width="2" height="1" fill="#7A3E12"/><rect x="6" y="5" width="3" height="1" fill="#FFD2B0"/><rect x="9" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="10" y="5" width="1" height="1" fill="#FFD2B0"/><rect x="12" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="6" width="1" height="1" fill="#7A3E12"/><rect x="4" y="6" width="4" height="1" fill="#FFD2B0"/><rect x="8" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="9" y="6" width="3" height="1" fill="#FFD2B0"/><rect x="12" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="7" width="2" height="1" fill="#7A3E12"/><rect x="5" y="7" width="5" height="1" fill="#FFD2B0"/><rect x="10" y="7" width="2" height="1" fill="#F0A97E"/><rect x="12" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="8" width="2" height="1" fill="#1B0F4A"/><rect x="5" y="8" width="4" height="1" fill="#FFD2B0"/><rect x="9" y="8" width="3" height="1" fill="#1B0F4A"/><rect x="4" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="5" y="9" width="5" height="1" fill="#C755A5"/><rect x="10" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="10" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="10" width="2" height="1" fill="#C755A5"/><rect x="6" y="10" width="1" height="1" fill="#E88BCB"/><rect x="7" y="10" width="4" height="1" fill="#C755A5"/><rect x="11" y="10" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="11" width="1" height="1" fill="#FFD2B0"/><rect x="4" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="5" y="11" width="5" height="1" fill="#C755A5"/><rect x="10" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="11" y="11" width="1" height="1" fill="#FFD2B0"/><rect x="12" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="12" width="2" height="1" fill="#1B0F4A"/><rect x="5" y="12" width="5" height="1" fill="#3A4FB8"/><rect x="10" y="12" width="2" height="1" fill="#1B0F4A"/><rect x="4" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="5" y="13" width="2" height="1" fill="#3A4FB8"/><rect x="7" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="8" y="13" width="2" height="1" fill="#3A4FB8"/><rect x="10" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="14" width="2" height="1" fill="#FFC627"/><rect x="6" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="8" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="9" y="14" width="2" height="1" fill="#FFC627"/><rect x="11" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="15" width="3" height="1" fill="#1B0F4A"/><rect x="9" y="15" width="3" height="1" fill="#1B0F4A"/></symbol>
<symbol id="qs-hero-b" viewBox="0 0 16 16" shape-rendering="crispEdges"><rect x="5" y="1" width="5" height="1" fill="#1B0F4A"/><rect x="4" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="5" y="2" width="5" height="1" fill="#0096DA"/><rect x="10" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="3" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="3" width="2" height="1" fill="#0096DA"/><rect x="6" y="3" width="1" height="1" fill="#FFC627"/><rect x="7" y="3" width="4" height="1" fill="#0096DA"/><rect x="11" y="3" width="3" height="1" fill="#1B0F4A"/><rect x="3" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="4" width="10" height="1" fill="#5FC4F5"/><rect x="14" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="5" width="2" height="1" fill="#7A3E12"/><rect x="6" y="5" width="3" height="1" fill="#FFD2B0"/><rect x="9" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="10" y="5" width="1" height="1" fill="#FFD2B0"/><rect x="12" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="6" width="1" height="1" fill="#7A3E12"/><rect x="4" y="6" width="4" height="1" fill="#FFD2B0"/><rect x="8" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="9" y="6" width="3" height="1" fill="#FFD2B0"/><rect x="12" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="7" width="2" height="1" fill="#7A3E12"/><rect x="5" y="7" width="5" height="1" fill="#FFD2B0"/><rect x="10" y="7" width="2" height="1" fill="#F0A97E"/><rect x="12" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="8" width="2" height="1" fill="#1B0F4A"/><rect x="5" y="8" width="4" height="1" fill="#FFD2B0"/><rect x="9" y="8" width="3" height="1" fill="#1B0F4A"/><rect x="4" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="5" y="9" width="5" height="1" fill="#C755A5"/><rect x="10" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="10" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="10" width="2" height="1" fill="#C755A5"/><rect x="6" y="10" width="1" height="1" fill="#E88BCB"/><rect x="7" y="10" width="4" height="1" fill="#C755A5"/><rect x="11" y="10" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="11" width="1" height="1" fill="#FFD2B0"/><rect x="4" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="5" y="11" width="5" height="1" fill="#C755A5"/><rect x="10" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="11" y="11" width="1" height="1" fill="#FFD2B0"/><rect x="12" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="12" width="2" height="1" fill="#1B0F4A"/><rect x="5" y="12" width="5" height="1" fill="#3A4FB8"/><rect x="10" y="12" width="2" height="1" fill="#1B0F4A"/><rect x="3" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="13" width="2" height="1" fill="#3A4FB8"/><rect x="6" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="8" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="9" y="13" width="2" height="1" fill="#3A4FB8"/><rect x="11" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="14" width="2" height="1" fill="#FFC627"/><rect x="5" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="9" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="10" y="14" width="2" height="1" fill="#FFC627"/><rect x="12" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="15" width="3" height="1" fill="#1B0F4A"/><rect x="10" y="15" width="3" height="1" fill="#1B0F4A"/></symbol>
<symbol id="qs-hero-jump" viewBox="0 0 16 16" shape-rendering="crispEdges"><rect x="5" y="1" width="5" height="1" fill="#1B0F4A"/><rect x="4" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="5" y="2" width="5" height="1" fill="#0096DA"/><rect x="10" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="3" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="3" width="2" height="1" fill="#0096DA"/><rect x="6" y="3" width="1" height="1" fill="#FFC627"/><rect x="7" y="3" width="4" height="1" fill="#0096DA"/><rect x="11" y="3" width="3" height="1" fill="#1B0F4A"/><rect x="3" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="4" width="10" height="1" fill="#5FC4F5"/><rect x="14" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="5" width="2" height="1" fill="#7A3E12"/><rect x="6" y="5" width="3" height="1" fill="#FFD2B0"/><rect x="9" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="10" y="5" width="1" height="1" fill="#FFD2B0"/><rect x="12" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="6" width="1" height="1" fill="#7A3E12"/><rect x="4" y="6" width="4" height="1" fill="#FFD2B0"/><rect x="8" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="9" y="6" width="3" height="1" fill="#FFD2B0"/><rect x="12" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="7" width="2" height="1" fill="#7A3E12"/><rect x="5" y="7" width="5" height="1" fill="#FFD2B0"/><rect x="10" y="7" width="2" height="1" fill="#F0A97E"/><rect x="12" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="8" width="2" height="1" fill="#1B0F4A"/><rect x="5" y="8" width="4" height="1" fill="#FFD2B0"/><rect x="9" y="8" width="3" height="1" fill="#1B0F4A"/><rect x="2" y="9" width="1" height="1" fill="#FFD2B0"/><rect x="3" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="9" width="6" height="1" fill="#C755A5"/><rect x="10" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="11" y="9" width="1" height="1" fill="#FFD2B0"/><rect x="2" y="10" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="10" width="2" height="1" fill="#C755A5"/><rect x="5" y="10" width="1" height="1" fill="#E88BCB"/><rect x="6" y="10" width="5" height="1" fill="#C755A5"/><rect x="11" y="10" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="4" y="11" width="6" height="1" fill="#C755A5"/><rect x="10" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="12" width="2" height="1" fill="#1B0F4A"/><rect x="5" y="12" width="5" height="1" fill="#3A4FB8"/><rect x="10" y="12" width="2" height="1" fill="#1B0F4A"/><rect x="2" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="3" y="13" width="2" height="1" fill="#3A4FB8"/><rect x="5" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="9" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="10" y="13" width="2" height="1" fill="#3A4FB8"/><rect x="12" y="13" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="14" width="2" height="1" fill="#FFC627"/><rect x="4" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="10" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="11" y="14" width="2" height="1" fill="#FFC627"/><rect x="13" y="14" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="15" width="3" height="1" fill="#1B0F4A"/><rect x="11" y="15" width="3" height="1" fill="#1B0F4A"/></symbol>
<symbol id="qs-coin" viewBox="0 0 12 12" shape-rendering="crispEdges"><rect x="4" y="0" width="4" height="1" fill="#1B0F4A"/><rect x="2" y="1" width="2" height="1" fill="#1B0F4A"/><rect x="4" y="1" width="4" height="1" fill="#FFC627"/><rect x="8" y="1" width="2" height="1" fill="#1B0F4A"/><rect x="1" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="2" width="2" height="1" fill="#FFC627"/><rect x="4" y="2" width="2" height="1" fill="#E9FF70"/><rect x="6" y="2" width="4" height="1" fill="#FFC627"/><rect x="10" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="3" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="3" width="1" height="1" fill="#FFC627"/><rect x="3" y="3" width="1" height="1" fill="#E9FF70"/><rect x="4" y="3" width="2" height="1" fill="#FFC627"/><rect x="6" y="3" width="1" height="1" fill="#1B0F4A"/><rect x="7" y="3" width="3" height="1" fill="#FFC627"/><rect x="10" y="3" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="4" width="2" height="1" fill="#FFC627"/><rect x="3" y="4" width="1" height="1" fill="#E9FF70"/><rect x="4" y="4" width="1" height="1" fill="#FFC627"/><rect x="5" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="6" y="4" width="5" height="1" fill="#FFC627"/><rect x="11" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="5" width="2" height="1" fill="#FFC627"/><rect x="3" y="5" width="1" height="1" fill="#E9FF70"/><rect x="4" y="5" width="1" height="1" fill="#FFC627"/><rect x="5" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="6" y="5" width="5" height="1" fill="#FFC627"/><rect x="11" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="6" width="4" height="1" fill="#FFC627"/><rect x="5" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="6" y="6" width="5" height="1" fill="#FFC627"/><rect x="11" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="7" width="4" height="1" fill="#FFC627"/><rect x="5" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="6" y="7" width="5" height="1" fill="#FFC627"/><rect x="11" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="8" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="8" width="3" height="1" fill="#FFC627"/><rect x="5" y="8" width="1" height="1" fill="#1B0F4A"/><rect x="6" y="8" width="4" height="1" fill="#FFC627"/><rect x="10" y="8" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="9" width="8" height="1" fill="#FFC627"/><rect x="10" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="2" y="10" width="2" height="1" fill="#1B0F4A"/><rect x="4" y="10" width="4" height="1" fill="#FFC627"/><rect x="8" y="10" width="2" height="1" fill="#1B0F4A"/><rect x="4" y="11" width="4" height="1" fill="#1B0F4A"/></symbol>
<symbol id="qs-block" viewBox="0 0 16 13" shape-rendering="crispEdges"><rect x="0" y="0" width="16" height="1" fill="#1B0F4A"/><rect x="0" y="1" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="1" width="14" height="1" fill="#C755A5"/><rect x="15" y="1" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="2" width="1" height="1" fill="#C755A5"/><rect x="2" y="2" width="11" height="1" fill="#E88BCB"/><rect x="13" y="2" width="2" height="1" fill="#C755A5"/><rect x="15" y="2" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="3" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="3" width="1" height="1" fill="#C755A5"/><rect x="2" y="3" width="1" height="1" fill="#E88BCB"/><rect x="3" y="3" width="4" height="1" fill="#C755A5"/><rect x="7" y="3" width="2" height="1" fill="#FFC627"/><rect x="9" y="3" width="6" height="1" fill="#C755A5"/><rect x="15" y="3" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="4" width="1" height="1" fill="#C755A5"/><rect x="2" y="4" width="1" height="1" fill="#E88BCB"/><rect x="3" y="4" width="4" height="1" fill="#C755A5"/><rect x="7" y="4" width="2" height="1" fill="#FFC627"/><rect x="9" y="4" width="6" height="1" fill="#C755A5"/><rect x="15" y="4" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="5" width="1" height="1" fill="#C755A5"/><rect x="2" y="5" width="1" height="1" fill="#E88BCB"/><rect x="3" y="5" width="1" height="1" fill="#C755A5"/><rect x="4" y="5" width="8" height="1" fill="#FFC627"/><rect x="12" y="5" width="3" height="1" fill="#C755A5"/><rect x="15" y="5" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="6" width="1" height="1" fill="#C755A5"/><rect x="2" y="6" width="1" height="1" fill="#E88BCB"/><rect x="3" y="6" width="2" height="1" fill="#C755A5"/><rect x="5" y="6" width="6" height="1" fill="#FFC627"/><rect x="11" y="6" width="4" height="1" fill="#C755A5"/><rect x="15" y="6" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="7" width="1" height="1" fill="#C755A5"/><rect x="2" y="7" width="1" height="1" fill="#E88BCB"/><rect x="3" y="7" width="3" height="1" fill="#C755A5"/><rect x="6" y="7" width="4" height="1" fill="#FFC627"/><rect x="10" y="7" width="5" height="1" fill="#C755A5"/><rect x="15" y="7" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="8" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="8" width="1" height="1" fill="#C755A5"/><rect x="2" y="8" width="1" height="1" fill="#E88BCB"/><rect x="3" y="8" width="2" height="1" fill="#C755A5"/><rect x="5" y="8" width="2" height="1" fill="#FFC627"/><rect x="7" y="8" width="2" height="1" fill="#C755A5"/><rect x="9" y="8" width="2" height="1" fill="#FFC627"/><rect x="11" y="8" width="4" height="1" fill="#C755A5"/><rect x="15" y="8" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="9" width="1" height="1" fill="#C755A5"/><rect x="2" y="9" width="1" height="1" fill="#E88BCB"/><rect x="3" y="9" width="1" height="1" fill="#C755A5"/><rect x="4" y="9" width="1" height="1" fill="#FFC627"/><rect x="5" y="9" width="6" height="1" fill="#C755A5"/><rect x="11" y="9" width="1" height="1" fill="#FFC627"/><rect x="12" y="9" width="3" height="1" fill="#C755A5"/><rect x="15" y="9" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="10" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="10" width="1" height="1" fill="#C755A5"/><rect x="2" y="10" width="1" height="1" fill="#E88BCB"/><rect x="3" y="10" width="12" height="1" fill="#C755A5"/><rect x="15" y="10" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="1" y="11" width="14" height="1" fill="#C755A5"/><rect x="15" y="11" width="1" height="1" fill="#1B0F4A"/><rect x="0" y="12" width="16" height="1" fill="#1B0F4A"/></symbol>
            <symbol id="qs-kid-laia" viewBox="0 0 160 220">
  <ellipse cx="80" cy="212" rx="46" ry="7" fill="#1B0F4A" opacity=".18"/>
  <path d="M58 150h44l6 52H52z" fill="#7A4BD0"/>
  <rect x="50" y="196" width="26" height="12" rx="6" fill="#1B0F4A"/><rect x="84" y="196" width="26" height="12" rx="6" fill="#1B0F4A"/>
  <path d="M46 112q34-16 68 0l8 46H38z" fill="#F25FC6"/>
  <path d="M46 118 24 150" stroke="#FFD9BF" stroke-width="12" stroke-linecap="round"/>
  <path d="M114 118l22 32" stroke="#FFD9BF" stroke-width="12" stroke-linecap="round"/>
  <circle cx="80" cy="66" r="44" fill="#FFD9BF"/>
  <path d="M36 64q0-48 44-48t44 48q-10-20-30-24-16 12-46 10-6 6-12 14z" fill="#E8572E"/><circle cx="34" cy="78" r="12" fill="#E8572E"/><circle cx="126" cy="78" r="12" fill="#E8572E"/>
  <ellipse cx="64" cy="70" rx="10" ry="13" fill="#fff"/><ellipse cx="96" cy="70" rx="10" ry="13" fill="#fff"/>
  <circle cx="66" cy="73" r="6.5" fill="#1B0F4A"/><circle cx="98" cy="73" r="6.5" fill="#1B0F4A"/>
  <circle cx="68" cy="70" r="2.2" fill="#fff"/><circle cx="100" cy="70" r="2.2" fill="#fff"/>
  <ellipse cx="52" cy="88" rx="7" ry="4" fill="#FF8FB8" opacity=".6"/><ellipse cx="108" cy="88" rx="7" ry="4" fill="#FF8FB8" opacity=".6"/>
  <path d="M68 92q12 12 24 0" fill="#fff" stroke="#1B0F4A" stroke-width="3" stroke-linecap="round"/>
  <path d="M120 156q30-40 10-70" stroke="#E9FF70" stroke-width="10" fill="none" stroke-linecap="round"/>
</symbol>
<symbol id="qs-kid-pol" viewBox="0 0 160 220">
  <ellipse cx="80" cy="212" rx="46" ry="7" fill="#1B0F4A" opacity=".18"/>
  <path d="M58 150h44l6 52H52z" fill="#1B0F4A"/>
  <rect x="50" y="196" width="26" height="12" rx="6" fill="#1B0F4A"/><rect x="84" y="196" width="26" height="12" rx="6" fill="#1B0F4A"/>
  <path d="M46 112q34-16 68 0l8 46H38z" fill="#0096DA"/>
  <path d="M46 118 24 150" stroke="#E8B48C" stroke-width="12" stroke-linecap="round"/>
  <path d="M114 118l22 32" stroke="#E8B48C" stroke-width="12" stroke-linecap="round"/>
  <circle cx="80" cy="66" r="44" fill="#E8B48C"/>
  <path d="M38 60q4-44 44-44 38 0 42 40-20-12-44-10-22 2-42 14z" fill="#2A1A10"/><path d="M40 52h82" stroke="#0096DA" stroke-width="12" stroke-linecap="round"/>
  <ellipse cx="64" cy="70" rx="10" ry="13" fill="#fff"/><ellipse cx="96" cy="70" rx="10" ry="13" fill="#fff"/>
  <circle cx="66" cy="73" r="6.5" fill="#1B0F4A"/><circle cx="98" cy="73" r="6.5" fill="#1B0F4A"/>
  <circle cx="68" cy="70" r="2.2" fill="#fff"/><circle cx="100" cy="70" r="2.2" fill="#fff"/>
  <ellipse cx="52" cy="88" rx="7" ry="4" fill="#FF8FB8" opacity=".6"/><ellipse cx="108" cy="88" rx="7" ry="4" fill="#FF8FB8" opacity=".6"/>
  <path d="M68 92q12 12 24 0" fill="#fff" stroke="#1B0F4A" stroke-width="3" stroke-linecap="round"/>
  <circle cx="140" cy="152" r="18" fill="#2196E3"/><circle cx="134" cy="146" r="3" fill="#06204A"/><circle cx="143" cy="144" r="3" fill="#06204A"/><circle cx="139" cy="153" r="3" fill="#06204A"/>
</symbol>
<symbol id="qs-kid-mei" viewBox="0 0 160 220">
  <ellipse cx="80" cy="212" rx="46" ry="7" fill="#1B0F4A" opacity=".18"/>
  <path d="M58 150h44l6 52H52z" fill="#C755A5"/>
  <rect x="50" y="196" width="26" height="12" rx="6" fill="#1B0F4A"/><rect x="84" y="196" width="26" height="12" rx="6" fill="#1B0F4A"/>
  <path d="M46 112q34-16 68 0l8 46H38z" fill="#E9FF70"/>
  <path d="M46 118 24 150" stroke="#FFE2C8" stroke-width="12" stroke-linecap="round"/>
  <path d="M114 118l22 32" stroke="#FFE2C8" stroke-width="12" stroke-linecap="round"/>
  <circle cx="80" cy="66" r="44" fill="#FFE2C8"/>
  <path d="M34 72q-4-56 46-56t46 56q-6-22-22-30-4 14-24 16 4-10 2-18-14 14-40 14z" fill="#5B2D8C"/><path d="M34 70q-6 50 6 70M126 70q6 50-6 70" stroke="#5B2D8C" stroke-width="14" stroke-linecap="round"/>
  <ellipse cx="64" cy="70" rx="10" ry="13" fill="#fff"/><ellipse cx="96" cy="70" rx="10" ry="13" fill="#fff"/>
  <circle cx="66" cy="73" r="6.5" fill="#1B0F4A"/><circle cx="98" cy="73" r="6.5" fill="#1B0F4A"/>
  <circle cx="68" cy="70" r="2.2" fill="#fff"/><circle cx="100" cy="70" r="2.2" fill="#fff"/>
  <ellipse cx="52" cy="88" rx="7" ry="4" fill="#FF8FB8" opacity=".6"/><ellipse cx="108" cy="88" rx="7" ry="4" fill="#FF8FB8" opacity=".6"/>
  <path d="M68 92q12 12 24 0" fill="#fff" stroke="#1B0F4A" stroke-width="3" stroke-linecap="round"/>
  <rect x="124" y="130" width="34" height="24" rx="8" fill="#1B0F4A"/><circle cx="134" cy="142" r="4" fill="#E5304B"/><circle cx="148" cy="138" r="3" fill="#FFC627"/><circle cx="148" cy="147" r="3" fill="#2196E3"/>
</symbol>
<symbol id="qs-kid-biel" viewBox="0 0 160 220">
  <ellipse cx="80" cy="212" rx="46" ry="7" fill="#1B0F4A" opacity=".18"/>
  <path d="M58 150h44l6 52H52z" fill="#0096DA"/>
  <rect x="50" y="196" width="26" height="12" rx="6" fill="#1B0F4A"/><rect x="84" y="196" width="26" height="12" rx="6" fill="#1B0F4A"/>
  <path d="M46 112q34-16 68 0l8 46H38z" fill="#FFC627"/>
  <path d="M46 118 24 150" stroke="#C98E6A" stroke-width="12" stroke-linecap="round"/>
  <path d="M114 118l22 32" stroke="#C98E6A" stroke-width="12" stroke-linecap="round"/>
  <circle cx="80" cy="66" r="44" fill="#C98E6A"/>
  <path d="M36 62q-2-46 44-46t44 46q-12-6-14-18-10 10-30 10t-30-10q-2 12-14 18z" fill="#1B0F4A"/><path d="M62 22 80 -4l18 26z" fill="#FFC627"/><circle cx="80" cy="-4" r="5" fill="#F25FC6"/>
  <ellipse cx="64" cy="70" rx="10" ry="13" fill="#fff"/><ellipse cx="96" cy="70" rx="10" ry="13" fill="#fff"/>
  <circle cx="66" cy="73" r="6.5" fill="#1B0F4A"/><circle cx="98" cy="73" r="6.5" fill="#1B0F4A"/>
  <circle cx="68" cy="70" r="2.2" fill="#fff"/><circle cx="100" cy="70" r="2.2" fill="#fff"/>
  <ellipse cx="52" cy="88" rx="7" ry="4" fill="#FF8FB8" opacity=".6"/><ellipse cx="108" cy="88" rx="7" ry="4" fill="#FF8FB8" opacity=".6"/>
  <path d="M68 92q12 12 24 0" fill="#fff" stroke="#1B0F4A" stroke-width="3" stroke-linecap="round"/>
  <path d="M150 70q-12 30-6 60" stroke="#fff" stroke-width="2"/><ellipse cx="150" cy="56" rx="16" ry="20" fill="#F25FC6"/>
</symbol>
            <symbol id="qs-chibi-star" viewBox="0 0 200 200">
  <path d="M100 8c8 0 12 6 15 12l20 40 44 6c14 2 18 18 8 27l-32 31 8 44c2 14-12 22-24 16l-39-21-39 21c-12 6-26-2-24-16l8-44-32-31c-10-9-6-25 8-27l44-6 20-40c3-6 7-12 15-12z" fill="url(#qs-g-gold)" stroke="#1B0F4A" stroke-width="5" stroke-linejoin="round"/>
  <g transform="translate(100 104) scale(1)">
    <ellipse cx="-20" cy="0" rx="13" ry="17" fill="#1B0F4A"/><ellipse cx="20" cy="0" rx="13" ry="17" fill="#1B0F4A"/>
    <ellipse cx="-20" cy="6" rx="9" ry="9" fill="#5B6BFF" opacity=".9"/><ellipse cx="20" cy="6" rx="9" ry="9" fill="#5B6BFF" opacity=".9"/>
    <circle cx="-24" cy="-6" r="5" fill="#fff"/><circle cx="16" cy="-6" r="5" fill="#fff"/>
    <circle cx="-15" cy="8" r="2.5" fill="#fff"/><circle cx="25" cy="8" r="2.5" fill="#fff"/>
    <ellipse cx="-34" cy="18" rx="9" ry="5" fill="#FF7FB0" opacity=".7"/><ellipse cx="34" cy="18" rx="9" ry="5" fill="#FF7FB0" opacity=".7"/>
    <path d="M-6 18q6 7 12 0" fill="none" stroke="#1B0F4A" stroke-width="3" stroke-linecap="round"/>
  </g>
</symbol>
<symbol id="qs-chibi-cloud" viewBox="0 0 220 170">
  <path d="M50 150c-30 0-44-22-40-42 4-22 26-30 40-26 2-32 30-52 58-46 18-24 60-22 74 8 30 0 46 26 36 52 14 20 0 54-30 54z" fill="url(#qs-g-cloud)" stroke="#1B0F4A" stroke-width="5" stroke-linejoin="round"/>
  <g transform="translate(112 104) scale(1)">
    <ellipse cx="-20" cy="0" rx="13" ry="17" fill="#1B0F4A"/><ellipse cx="20" cy="0" rx="13" ry="17" fill="#1B0F4A"/>
    <ellipse cx="-20" cy="6" rx="9" ry="9" fill="#5B6BFF" opacity=".9"/><ellipse cx="20" cy="6" rx="9" ry="9" fill="#5B6BFF" opacity=".9"/>
    <circle cx="-24" cy="-6" r="5" fill="#fff"/><circle cx="16" cy="-6" r="5" fill="#fff"/>
    <circle cx="-15" cy="8" r="2.5" fill="#fff"/><circle cx="25" cy="8" r="2.5" fill="#fff"/>
    <ellipse cx="-34" cy="18" rx="9" ry="5" fill="#FF7FB0" opacity=".7"/><ellipse cx="34" cy="18" rx="9" ry="5" fill="#FF7FB0" opacity=".7"/>
    <path d="M-6 18q6 7 12 0" fill="none" stroke="#1B0F4A" stroke-width="3" stroke-linecap="round"/>
  </g>
</symbol>
<symbol id="qs-chibi-planet" viewBox="0 0 240 200">
  <path d="M20 128c-10-20 50-50 110-58s116 6 106 30" fill="none" stroke="#1B0F4A" stroke-width="16" stroke-linecap="round"/>
  <path d="M20 128c-10-20 50-50 110-58s116 6 106 30" fill="none" stroke="#E9FF70" stroke-width="9" stroke-linecap="round"/>
  <circle cx="120" cy="104" r="76" fill="url(#qs-g-pink)" stroke="#1B0F4A" stroke-width="5"/>
  <g transform="translate(120 104) scale(1)">
    <ellipse cx="-20" cy="0" rx="13" ry="17" fill="#1B0F4A"/><ellipse cx="20" cy="0" rx="13" ry="17" fill="#1B0F4A"/>
    <ellipse cx="-20" cy="6" rx="9" ry="9" fill="#5B6BFF" opacity=".9"/><ellipse cx="20" cy="6" rx="9" ry="9" fill="#5B6BFF" opacity=".9"/>
    <circle cx="-24" cy="-6" r="5" fill="#fff"/><circle cx="16" cy="-6" r="5" fill="#fff"/>
    <circle cx="-15" cy="8" r="2.5" fill="#fff"/><circle cx="25" cy="8" r="2.5" fill="#fff"/>
    <ellipse cx="-34" cy="18" rx="9" ry="5" fill="#FF7FB0" opacity=".7"/><ellipse cx="34" cy="18" rx="9" ry="5" fill="#FF7FB0" opacity=".7"/>
    <path d="M-6 18q6 7 12 0" fill="none" stroke="#1B0F4A" stroke-width="3" stroke-linecap="round"/>
  </g>
  <path d="M236 98c10 20-50 50-110 58S10 150 20 128" fill="none" stroke="#1B0F4A" stroke-width="16" stroke-linecap="round"/>
  <path d="M236 98c10 20-50 50-110 58S10 150 20 128" fill="none" stroke="#E9FF70" stroke-width="9" stroke-linecap="round"/>
</symbol>
<symbol id="qs-chibi-ball" viewBox="0 0 200 200">
  <circle cx="100" cy="104" r="86" fill="url(#qs-g-blue)" stroke="#1B0F4A" stroke-width="5"/>
  <circle cx="70" cy="44" r="9" fill="#06204A"/><circle cx="96" cy="36" r="9" fill="#06204A"/><circle cx="84" cy="60" r="9" fill="#06204A"/>
  <g transform="translate(104 112) scale(1)">
    <ellipse cx="-20" cy="0" rx="13" ry="17" fill="#1B0F4A"/><ellipse cx="20" cy="0" rx="13" ry="17" fill="#1B0F4A"/>
    <ellipse cx="-20" cy="6" rx="9" ry="9" fill="#5B6BFF" opacity=".9"/><ellipse cx="20" cy="6" rx="9" ry="9" fill="#5B6BFF" opacity=".9"/>
    <circle cx="-24" cy="-6" r="5" fill="#fff"/><circle cx="16" cy="-6" r="5" fill="#fff"/>
    <circle cx="-15" cy="8" r="2.5" fill="#fff"/><circle cx="25" cy="8" r="2.5" fill="#fff"/>
    <ellipse cx="-34" cy="18" rx="9" ry="5" fill="#FF7FB0" opacity=".7"/><ellipse cx="34" cy="18" rx="9" ry="5" fill="#FF7FB0" opacity=".7"/>
    <path d="M-6 18q6 7 12 0" fill="none" stroke="#1B0F4A" stroke-width="3" stroke-linecap="round"/>
  </g>
</symbol>
          </defs>
        </svg>

        {* ==============================================================
           1. HERO
           ============================================================== *}
        <section class="qs-hero" data-qs-sec aria-labelledby="qs-title">
          <div class="qs-hero__mascots" aria-hidden="true">
            <svg class="qs-float" style="--x:8%;--y:20%;--w:150;--r:-12deg;--t:5s" viewBox="0 0 200 200"><use href="#qs-chibi-star"/></svg>
            <svg class="qs-float" style="--x:84%;--y:14%;--w:180;--r:8deg;--t:6.5s" viewBox="0 0 220 170"><use href="#qs-chibi-cloud"/></svg>
            <svg class="qs-float" style="--x:6%;--y:70%;--w:190;--r:10deg;--t:7s" viewBox="0 0 240 200"><use href="#qs-chibi-planet"/></svg>
            <svg class="qs-float" style="--x:86%;--y:68%;--w:150;--r:-8deg;--t:5.6s" viewBox="0 0 200 200"><use href="#qs-chibi-ball"/></svg>
          </div>

          <div class="qs-hero__copy">
            <h1 class="qs-title" id="qs-title"><span>Qui</span><span>som</span></h1>
            <p class="qs-manifesto" data-cd-reveal>
              <b>CAN DIVERSIÓ</b> és un centre d'oci familiar creat amb un sol objectiu:
              que cada visita sigui una aventura. El parc infantil i les festes d’aniversari
              són el nostre espai per jugar plegats. Gurpreet, Harmeet i Luck
              us esperen perquè torneu a casa amb ganes de repetir.
            </p>
            <a class="qs-scroll" href="#qs-level">Comença la partida ↓</a>
          </div>
        </section>

        {* ==============================================================
           2. NIVELL 1 — scroll-driven pixel platformer
           ============================================================== *}
        <section class="qs-level" id="qs-level" data-qs-level data-qs-sec aria-labelledby="qs-level-title">
          <div class="qs-level__stick">
            <div class="qs-hud" aria-hidden="true">
              <span>NIVELL 1-1</span>
              <span>PUNTS <b data-qs-score>000000</b></span>
              <span><svg viewBox="0 0 12 12"><use href="#qs-coin"/></svg> × <b data-qs-coins>00</b></span>
            </div>
            <h2 class="qs-level__title" id="qs-level-title">Tot en una sola parada</h2>

            <div class="qs-world" data-qs-world>
              <i class="qs-pxcloud" style="--x:6%;--y:16%;--s:1"></i>
              <i class="qs-pxcloud" style="--x:28%;--y:10%;--s:1.4"></i>
              <i class="qs-pxcloud" style="--x:51%;--y:20%;--s:1"></i>
              <i class="qs-pxcloud" style="--x:72%;--y:12%;--s:1.3"></i>
              <i class="qs-pxcloud" style="--x:93%;--y:18%;--s:1"></i>
              <i class="qs-hill" style="--x:3%;--s:1.4"></i>
              <i class="qs-hill" style="--x:41%;--s:1"></i>
              <i class="qs-hill" style="--x:68%;--s:1.6"></i>
              <svg class="qs-block" data-qs-jump style="--x:8%;--y:3" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:18%;--y:3" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:19.2%;--y:3" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:31%;--y:4" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:45%;--y:3" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:46.2%;--y:3" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:47.4%;--y:3" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:60%;--y:4" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:74%;--y:3" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:86%;--y:3" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-block" data-qs-jump style="--x:87.2%;--y:3" viewBox="0 0 16 13" aria-hidden="true"><use href="#qs-block"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:13%;--y:2" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:14.2%;--y:2" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:15.4%;--y:2" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:25%;--y:5" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:26.2%;--y:5" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:38%;--y:2" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:39.2%;--y:2" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:52%;--y:6" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:53.2%;--y:6" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:54.4%;--y:6" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:66%;--y:2" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:67.2%;--y:2" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:80%;--y:5" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:81.2%;--y:5" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <svg class="qs-coin" data-qs-coin style="--x:92%;--y:2" viewBox="0 0 12 12" aria-hidden="true"><use href="#qs-coin"/></svg>
              <div class="qs-sign" style="--x:11%">
                <div class="qs-sign__board"><strong>Parc infantil</strong><span>Un espai per saltar, jugar i descobrir.</span></div>
                <i class="qs-sign__post" aria-hidden="true"></i>
              </div>
              <div class="qs-sign" style="--x:34%">
                <div class="qs-sign__board"><strong>Parc infantil</strong><span>Tobogans, piscina de boles i inflables gegants, a cobert.</span></div>
                <i class="qs-sign__post" aria-hidden="true"></i>
              </div>
              <div class="qs-sign" style="--x:57%">
                <div class="qs-sign__board"><strong>Festes</strong><span>Aniversaris per celebrar amb tota la colla.</span></div>
                <i class="qs-sign__post" aria-hidden="true"></i>
              </div>
              <div class="qs-sign" style="--x:78%">
                <div class="qs-sign__board"><strong>Festes</strong><span>Sala per a aniversaris i celebracions infantils.</span></div>
                <i class="qs-sign__post" aria-hidden="true"></i>
              </div>
              <div class="qs-goal" style="--x:97%">
                <i class="qs-goal__pole" aria-hidden="true"></i>
                <span class="qs-goal__flag">Can Diversió</span>
              </div>
              <div class="qs-ground" aria-hidden="true"></div>
            </div>

            <div class="qs-player" data-qs-player aria-hidden="true">
              <svg class="qs-player__a" viewBox="0 0 16 16"><use href="#qs-hero-a"/></svg>
              <svg class="qs-player__b" viewBox="0 0 16 16"><use href="#qs-hero-b"/></svg>
              <svg class="qs-player__j" viewBox="0 0 16 16"><use href="#qs-hero-jump"/></svg>
            </div>
            <p class="qs-level__clear" aria-hidden="true">Nivell superat!</p>
          </div>
        </section>

        {* ==============================================================
           4. VALORS — chibi mascots
           ============================================================== *}
        <section class="qs-values" data-qs-sec aria-labelledby="qs-values-title">
          <div class="qs-wrap">
            <h2 class="qs-h2 qs-h2--light" id="qs-values-title" data-cd-reveal>El que ens mou</h2>
            <div class="qs-values__grid">
              <article class="qs-value" data-cd-reveal style="--cd-d:0.00s">
                <div class="qs-value__art"><svg viewBox="0 0 200 200" aria-hidden="true"><use href="#qs-chibi-star"/></svg></div>
                <h3>Diversió</h3><p>Cada racó està pensat per jugar, riure i tornar-hi.</p>
              </article>
              <article class="qs-value" data-cd-reveal style="--cd-d:0.12s">
                <div class="qs-value__art"><svg viewBox="0 0 220 170" aria-hidden="true"><use href="#qs-chibi-cloud"/></svg></div>
                <h3>Tranquil·litat</h3><p>Espais a cobert i pensats perquè les famílies estiguin a gust.</p>
              </article>
              <article class="qs-value" data-cd-reveal style="--cd-d:0.24s">
                <div class="qs-value__art"><svg viewBox="0 0 240 200" aria-hidden="true"><use href="#qs-chibi-planet"/></svg></div>
                <h3>Família</h3><p>Activitats per a totes les edats: dels més petits als avis.</p>
              </article>
              <article class="qs-value" data-cd-reveal style="--cd-d:0.36s">
                <div class="qs-value__art"><svg viewBox="0 0 200 200" aria-hidden="true"><use href="#qs-chibi-ball"/></svg></div>
                <h3>Energia</h3><p>Jocs al parc i festes per compartir bons moments.</p>
              </article>
            </div>
          </div>
        </section>

        {* ==============================================================
           5. FINAL — wave + stickers + CTA (as moblinks' footer)
           ============================================================== *}
        <section class="qs-end" data-qs-sec aria-labelledby="qs-end-title">
          <svg class="qs-end__wave" viewBox="0 0 1440 120" preserveAspectRatio="none" aria-hidden="true">
            <path d="M0 60Q120 0 240 60T480 60T720 60T960 60T1200 60T1440 60V120H0z"/>
          </svg>
          <div class="qs-end__stickers" aria-hidden="true">
            <svg style="--x:6%;--y:30%;--r:-14deg" viewBox="0 0 16 13"><use href="#qs-block"/></svg>
            <svg style="--x:90%;--y:24%;--r:12deg" viewBox="0 0 12 12"><use href="#qs-coin"/></svg>
            <svg style="--x:16%;--y:72%;--r:8deg" viewBox="0 0 12 12"><use href="#qs-coin"/></svg>
            <svg style="--x:82%;--y:70%;--r:-6deg" viewBox="0 0 200 200"><use href="#qs-chibi-star"/></svg>
          </div>
          <div class="qs-wrap qs-end__inner">
            <h2 class="qs-h2 qs-h2--light" id="qs-end-title" data-cd-reveal>Preparats per jugar?</h2>
            <p class="qs-lead qs-lead--light" data-cd-reveal>Vine a conèixer-nos: la partida comença a la porta.</p>
            <div class="qs-end__facts" data-cd-reveal>
              <span><b>Adreça</b> <i>Carrer de la Tècnica, 3, 17178 Les Preses, Girona</i></span>
              <span><b>Horari</b> <i>Dimarts a divendres laborables: 16:00–21:00 · Dissabte i diumenge: 11:00–22:00</i></span>
              <span><b>Telèfon</b> <i><a href="tel:+34621195398">621 19 53 98</a></i></span>
            </div>
            <a class="qs-btn" href="{$cdBook}" data-cd-reveal>Reserva la teva visita</a>
          </div>
        </section>

        {if $cms.content|strip_tags|trim}
          <section class="qs-cms">
            <div class="qs-wrap rich-text">{$cms.content nofilter}</div>
          </section>
        {/if}

      </div>

      {hook h="displayContentWrapperBottom"}
    </div>
  {/block}

  {block name='right_column'}{/block}
{/block}
