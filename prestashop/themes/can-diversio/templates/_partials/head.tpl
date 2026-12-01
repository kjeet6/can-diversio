{extends file='parent:_partials/head.tpl'}

{block name='head_preload'}
  {$smarty.block.parent}

  {* Parc infantil page: paint its night sky from the very first frame, so the
     cloud warp from the home never flashes white while CSS loads. *}
  {if isset($page.body_classes['cms-id-7'])}
    <style>html,body{literal}{background:#0B1240}{/literal}</style>
  {/if}

  {* Both fonts are self-hosted in this child theme, so no request ever leaves
     for Google. They are preloaded because the menu sits above the fold and
     would otherwise flash in the fallback face on every page.
     Built by tools/build-fonts.sh — subset down to 16 KB / 5 KB. *}
  <link rel="preload" as="font" type="font/woff2" crossorigin
        href="{$urls.child_theme_assets}fonts/anton-400.woff2">
  <link rel="preload" as="font" type="font/woff2" crossorigin
        href="{$urls.child_theme_assets}fonts/luckiest-guy-400.woff2">
  <link rel="preload" as="font" type="font/woff2" crossorigin
        href="{$urls.child_theme_assets}fonts/fredoka-600.woff2">
  <link rel="preload" as="font" type="font/woff2" crossorigin
        href="{$urls.child_theme_assets}fonts/noto-emoji.woff2">
{/block}

{block name='head_icons'}
  {* Versioned child-theme favicon avoids browsers retaining the old white one. *}
  <link rel="icon" type="image/png" sizes="256x256"
        href="{$urls.child_theme_assets}img/favicon-v2.png">
  <link rel="shortcut icon" type="image/png"
        href="{$urls.child_theme_assets}img/favicon-v2.png">
{/block}
