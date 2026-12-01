{**
 * Can Diversió — language selector
 *
 * Replaces hummingbird's native <select> with a pill button and a small
 * dropdown of plain links, styled to match the header bar (cd-nav.css) and
 * driven by cd-nav.js. Plain links keep it working without JavaScript too:
 * the list is only hidden once the script has run.
 *}
<div class="cd-lang" data-cd-lang>
  <button class="cd-lang__btn" type="button" aria-haspopup="true"
          aria-expanded="false" aria-controls="cd-lang-list"
          aria-label="{l s='Change language' d='Shop.Theme.Global'}: {$current_language.name_simple}">
    <span>{$current_language.iso_code|upper}</span>
    <svg class="cd-lang__caret" viewBox="0 0 12 8" aria-hidden="true"><path d="M1.5 1.5 6 6l4.5-4.5"/></svg>
  </button>
  <ul class="cd-lang__list" id="cd-lang-list">
    {foreach from=$languages item=language}
      <li>
        <a class="cd-lang__opt" href="{url entity='language' id=$language.id_lang}"
           hreflang="{$language.iso_code}" lang="{$language.iso_code}"
           {if $language.id_lang == $current_language.id_lang}aria-current="true"{/if}>
          <b>{$language.iso_code|upper}</b> {$language.name_simple}
        </a>
      </li>
    {/foreach}
  </ul>
</div>
