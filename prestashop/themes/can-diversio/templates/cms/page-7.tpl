{**
 * Can Diversió — PARC INFANTIL (CMS page id 7)
 *
 * Resolved ahead of cms/page.tpl by TemplateFinder (classes/TemplateFinder.php).
 * A scroll-driven landing page, inspired by bombon.rs and set in space:
 *
 *   1. INTRO    clouds part on scroll to reveal "Benvinguts al parc infantil"
 *   2. ESCENA   a candy planet: a rocket launches, little helper aliens carry
 *               in a new one; the "+" hotspots open photos of the park
 *   3. PACKS    slogan + four party packs; hovering a card pops out its props
 *   4. PREUS    park tickets and party prices
 *   5. OPINIONS review cards swiped left/right by scrolling, Tinder style
 *   6. RESERVA  interactive booking builder → prefilled contact form
 *
 * Styles: assets/css/cd-parc.css · Behaviour: assets/js/cd-parc.js
 *
 * PROTOTYPE CONTENT — search for `data-cd-pending`:
 *   • every price is a placeholder, not the shop's real tariff;
 *   • the reviews are sample copy, labelled as such on the page;
 *   • the show / lunch details of the packs are to be confirmed.
 * The helper aliens are an original design (not any existing character).
 *}
{extends file=$layout}

{block name='breadcrumb'}{/block}

{block name='content_columns'}
  {block name='left_column'}{/block}

  {block name='content_wrapper'}
    {assign var=cdAssets value=$urls.child_theme_assets}
    {assign var=cdImg value="`$cdAssets`img/"}
    {assign var=cdVideo value="`$cdAssets`video/"}

    <script>document.documentElement.classList.add('cd-js');</script>

    <div id="center-column" class="center-column page cd-parc">
      {hook h="displayContentWrapperTop"}

      <div id="content" class="page-content page-content--cms">

        {* ==============================================================
           SHARED ART — 3D-sticker symbols used across the page
           ============================================================== *}
        <svg class="pk-defs" width="0" height="0" aria-hidden="true" focusable="false">
          <defs>
            <radialGradient id="pk-g-pink" cx=".35" cy=".3" r=".85"><stop offset="0" stop-color="#FFC4EC"/><stop offset=".5" stop-color="#F25FC6"/><stop offset="1" stop-color="#9C1E7A"/></radialGradient>
            <radialGradient id="pk-g-lime" cx=".35" cy=".3" r=".85"><stop offset="0" stop-color="#F6FFB8"/><stop offset=".5" stop-color="#C9EE3F"/><stop offset="1" stop-color="#7DA312"/></radialGradient>
            <radialGradient id="pk-g-purple" cx=".35" cy=".3" r=".85"><stop offset="0" stop-color="#D9B8FF"/><stop offset=".5" stop-color="#8A4FBE"/><stop offset="1" stop-color="#42186E"/></radialGradient>
            <radialGradient id="pk-g-blue" cx=".35" cy=".3" r=".85"><stop offset="0" stop-color="#B8E6FF"/><stop offset=".5" stop-color="#2196E3"/><stop offset="1" stop-color="#0A3466"/></radialGradient>
            <radialGradient id="pk-g-gold" cx=".35" cy=".3" r=".85"><stop offset="0" stop-color="#FFF3C0"/><stop offset=".55" stop-color="#FFC627"/><stop offset="1" stop-color="#B07F00"/></radialGradient>
            <radialGradient id="pk-g-white" cx=".35" cy=".3" r=".9"><stop offset="0" stop-color="#fff"/><stop offset=".6" stop-color="#EEF0FA"/><stop offset="1" stop-color="#B9BED6"/></radialGradient>
            <radialGradient id="pk-g-red" cx=".35" cy=".3" r=".85"><stop offset="0" stop-color="#FF9AA8"/><stop offset=".5" stop-color="#E5304B"/><stop offset="1" stop-color="#8E1025"/></radialGradient>
            <linearGradient id="pk-g-flame" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#FFF6C2"/><stop offset=".4" stop-color="#FFC627"/><stop offset="1" stop-color="#FF5A1F" stop-opacity="0"/></linearGradient>

            {* --- Candies (the candy-planet props) --- *}
            <symbol id="pk-bear" viewBox="0 0 120 140">
              <circle cx="32" cy="22" r="16" fill="url(#pk-g-pink)"/><circle cx="88" cy="22" r="16" fill="url(#pk-g-pink)"/>
              <ellipse cx="60" cy="42" rx="36" ry="32" fill="url(#pk-g-pink)"/>
              <ellipse cx="60" cy="100" rx="40" ry="38" fill="url(#pk-g-pink)"/>
              <ellipse cx="20" cy="88" rx="13" ry="20" fill="url(#pk-g-pink)" transform="rotate(25 20 88)"/>
              <ellipse cx="100" cy="88" rx="13" ry="20" fill="url(#pk-g-pink)" transform="rotate(-25 100 88)"/>
              <ellipse cx="36" cy="132" rx="16" ry="10" fill="url(#pk-g-pink)"/><ellipse cx="84" cy="132" rx="16" ry="10" fill="url(#pk-g-pink)"/>
              <ellipse cx="46" cy="30" rx="10" ry="6" fill="#fff" opacity=".55" transform="rotate(-25 46 30)"/>
              <ellipse cx="42" cy="84" rx="12" ry="7" fill="#fff" opacity=".45" transform="rotate(-25 42 84)"/>
            </symbol>
            <symbol id="pk-crown" viewBox="0 0 140 100">
              <path d="M12 86 6 30l34 24 30-40 30 40 34-24-6 56z" fill="url(#pk-g-lime)"/>
              <circle cx="6" cy="28" r="9" fill="url(#pk-g-lime)"/><circle cx="70" cy="12" r="10" fill="url(#pk-g-lime)"/><circle cx="134" cy="28" r="9" fill="url(#pk-g-lime)"/>
              <rect x="10" y="78" width="120" height="16" rx="8" fill="url(#pk-g-lime)"/>
              <ellipse cx="44" cy="62" rx="14" ry="6" fill="#fff" opacity=".5" transform="rotate(-20 44 62)"/>
            </symbol>
            <symbol id="pk-lolly" viewBox="0 0 100 200">
              <rect x="46" y="86" width="8" height="112" rx="4" fill="url(#pk-g-white)"/>
              <circle cx="50" cy="50" r="46" fill="url(#pk-g-purple)"/>
              <path d="M50 50m-30 0a30 30 0 1 0 60 0a22 22 0 1 0-44 0a14 14 0 1 0 28 0" fill="none" stroke="#fff" stroke-width="7" opacity=".85"/>
              <ellipse cx="34" cy="28" rx="12" ry="7" fill="#fff" opacity=".55" transform="rotate(-35 34 28)"/>
            </symbol>
            <symbol id="pk-flower" viewBox="0 0 120 120">
              <g fill="url(#pk-g-lime)">
                <circle cx="60" cy="24" r="26"/><circle cx="96" cy="52" r="26"/><circle cx="82" cy="94" r="26"/><circle cx="38" cy="94" r="26"/><circle cx="24" cy="52" r="26"/>
                <circle cx="60" cy="62" r="30"/>
              </g>
              <circle cx="60" cy="62" r="16" fill="#F4B8D8"/>
              <ellipse cx="44" cy="30" rx="12" ry="6" fill="#fff" opacity=".5" transform="rotate(-25 44 30)"/>
            </symbol>
            <symbol id="pk-cane" viewBox="0 0 80 200">
              <path d="M22 196V52a28 28 0 0 1 56 0v12" fill="none" stroke="url(#pk-g-white)" stroke-width="20" stroke-linecap="round"/>
              <path d="M22 196V52a28 28 0 0 1 56 0v12" fill="none" stroke="#8A4FBE" stroke-width="20" stroke-linecap="round" stroke-dasharray="14 18"/>
            </symbol>
            <symbol id="pk-drop" viewBox="0 0 60 56">
              <path d="M6 50C4 26 16 6 30 6s26 20 24 44c-6 4-42 4-48 0z" fill="url(#pk-g-purple)"/>
              <ellipse cx="22" cy="20" rx="7" ry="4" fill="#fff" opacity=".5" transform="rotate(-30 22 20)"/>
            </symbol>

            {* --- Rocket + helper alien --- *}
            <symbol id="pk-rocket" viewBox="0 0 80 160">
              <path d="M20 96 2 132l20-6zM60 96l18 36-20-6z" fill="url(#pk-g-pink)"/>
              <path d="M40 4C60 24 66 56 64 92c-1 16-4 26-6 30H22c-2-4-5-14-6-30-2-36 4-68 24-88z" fill="url(#pk-g-white)"/>
              <path d="M40 4c9 9 15 20 18 32H22c3-12 9-23 18-32z" fill="url(#pk-g-red)"/>
              <circle cx="40" cy="62" r="12" fill="url(#pk-g-blue)" stroke="#9AA6BF" stroke-width="4"/>
              <rect x="24" y="120" width="32" height="10" rx="4" fill="#5A6380"/>
              <ellipse cx="28" cy="76" rx="4" ry="18" fill="#fff" opacity=".8"/>
            </symbol>
            <symbol id="pk-alien" viewBox="0 0 80 110">
              <path d="M30 18 22 2M50 18l8-16" stroke="#7DA312" stroke-width="4" stroke-linecap="round"/>
              <circle cx="22" cy="2" r="5" fill="url(#pk-g-pink)"/><circle cx="58" cy="2" r="5" fill="url(#pk-g-pink)"/>
              <rect x="10" y="14" width="60" height="70" rx="30" fill="url(#pk-g-lime)"/>
              <circle cx="30" cy="42" r="10" fill="#fff"/><circle cx="50" cy="42" r="10" fill="#fff"/>
              <circle cx="32" cy="44" r="5" fill="#1B0F4A"/><circle cx="52" cy="44" r="5" fill="#1B0F4A"/>
              <path d="M30 62q10 8 20 0" fill="none" stroke="#1B0F4A" stroke-width="3.5" stroke-linecap="round"/>
              <rect class="pk-alien__leg-a" x="22" y="80" width="10" height="24" rx="5" fill="#7DA312"/>
              <rect class="pk-alien__leg-b" x="48" y="80" width="10" height="24" rx="5" fill="#7DA312"/>
              <ellipse cx="26" cy="26" rx="8" ry="5" fill="#fff" opacity=".5" transform="rotate(-30 26 26)"/>
            </symbol>

            <symbol id="pk-ufo" viewBox="0 0 140 80">
              <ellipse cx="70" cy="30" rx="30" ry="24" fill="url(#pk-g-blue)" opacity=".85"/>
              <ellipse cx="60" cy="20" rx="9" ry="6" fill="#fff" opacity=".7"/>
              <ellipse cx="70" cy="46" rx="66" ry="18" fill="url(#pk-g-white)"/>
              <ellipse cx="70" cy="44" rx="66" ry="8" fill="#fff" opacity=".5"/>
              <circle cx="30" cy="50" r="5" fill="url(#pk-g-gold)"/><circle cx="56" cy="55" r="5" fill="url(#pk-g-pink)"/>
              <circle cx="84" cy="55" r="5" fill="url(#pk-g-lime)"/><circle cx="110" cy="50" r="5" fill="url(#pk-g-gold)"/>
            </symbol>

            {* --- Pack props --- *}
            <symbol id="pk-balloon" viewBox="0 0 60 110">
              <path d="M30 76q-6 16 4 32" fill="none" stroke="#fff" stroke-width="2"/>
              <ellipse cx="30" cy="36" rx="26" ry="32" fill="url(#pk-g-pink)"/>
              <path d="M26 66h8l-4 8z" fill="#C2338F"/>
              <ellipse cx="20" cy="22" rx="7" ry="11" fill="#fff" opacity=".55" transform="rotate(-20 20 22)"/>
            </symbol>
            <symbol id="pk-cake" viewBox="0 0 120 110">
              <rect x="56" y="6" width="8" height="24" rx="3" fill="url(#pk-g-blue)"/>
              <path d="M60 0c5 6 5 10 0 12-5-2-5-6 0-12z" fill="url(#pk-g-gold)"/>
              <rect x="14" y="30" width="92" height="36" rx="10" fill="url(#pk-g-pink)"/>
              <rect x="6" y="62" width="108" height="42" rx="12" fill="url(#pk-g-white)"/>
              <path d="M6 70q14 14 27 0t27 0 27 0 27 0" fill="none" stroke="#F25FC6" stroke-width="6"/>
            </symbol>
            <symbol id="pk-pin" viewBox="0 0 60 140">
              <path d="M30 4c11 0 15 12 12 26-2 9-5 14-5 19 0 6 14 22 14 49 0 22-9 38-21 38S9 120 9 98c0-27 14-43 14-49 0-5-3-10-5-19C15 16 19 4 30 4z" fill="url(#pk-g-white)"/>
              <path d="M19.6 38.5h20.8l-.9 4.5H20.5zM18.6 46.5h22.8l-.6 4H19.2z" fill="#E5304B"/>
              <ellipse cx="20" cy="88" rx="4.5" ry="16" fill="#fff" opacity=".8"/>
            </symbol>
            <symbol id="pk-ball" viewBox="0 0 100 100">
              <circle cx="50" cy="50" r="46" fill="url(#pk-g-blue)"/>
              <circle cx="40" cy="32" r="6.5" fill="#06204A"/><circle cx="58" cy="29" r="6.5" fill="#06204A"/><circle cx="50" cy="47" r="6.5" fill="#06204A"/>
              <ellipse cx="30" cy="24" rx="12" ry="7" fill="#fff" opacity=".55" transform="rotate(-35 30 24)"/>
            </symbol>
            <symbol id="pk-pizza" viewBox="0 0 120 120">
              <path d="M10 14q50-20 100 0L60 112z" fill="url(#pk-g-gold)"/>
              <path d="M10 14q50-20 100 0l-6 12q-44-16-88 0z" fill="#D98A1E"/>
              <circle cx="46" cy="40" r="9" fill="url(#pk-g-red)"/><circle cx="74" cy="44" r="9" fill="url(#pk-g-red)"/><circle cx="60" cy="72" r="8" fill="url(#pk-g-red)"/>
            </symbol>
            <symbol id="pk-drink" viewBox="0 0 70 120">
              <path d="M44 0 38 28" stroke="#E5304B" stroke-width="6" stroke-linecap="round"/>
              <path d="M8 26h54l-8 90H16z" fill="url(#pk-g-blue)"/>
              <rect x="4" y="20" width="62" height="12" rx="6" fill="url(#pk-g-white)"/>
              <ellipse cx="20" cy="60" rx="4" ry="20" fill="#fff" opacity=".6"/>
            </symbol>
            <symbol id="pk-star" viewBox="0 0 100 100">
              <path d="M50 6c3 0 5 2 6 4l10 20 22 3c6 1 8 8 4 12L76 61l4 22c1 6-5 10-10 7L50 80 30 90c-5 3-11-1-10-7l4-22L8 45c-4-4-2-11 4-12l22-3 10-20c1-2 3-4 6-4z" fill="url(#pk-g-gold)"/>
              <ellipse cx="40" cy="36" rx="8" ry="5" fill="#fff" opacity=".6" transform="rotate(-30 40 36)"/>
            </symbol>
            <symbol id="pk-mic" viewBox="0 0 70 130">
              <rect x="28" y="56" width="14" height="70" rx="7" fill="url(#pk-g-white)"/>
              <circle cx="35" cy="34" r="30" fill="url(#pk-g-purple)"/>
              <path d="M12 26h46M8 38h54" stroke="#fff" stroke-width="3" opacity=".5"/>
            </symbol>
            <symbol id="pk-hat" viewBox="0 0 120 110">
              <rect x="30" y="8" width="60" height="70" rx="6" fill="url(#pk-g-purple)"/>
              <rect x="30" y="56" width="60" height="12" fill="#F25FC6"/>
              <ellipse cx="60" cy="86" rx="58" ry="18" fill="url(#pk-g-purple)"/>
              <path d="M96 10l4 8 8 1-6 6 2 8-8-4-8 4 2-8-6-6 8-1z" fill="url(#pk-g-gold)"/>
            </symbol>
          </defs>
        </svg>

        {* ==============================================================
           1. INTRO — clouds part to welcome you
           ============================================================== *}
        <section class="pk-intro" data-pk-intro aria-labelledby="pk-title">
          <div class="pk-intro__stick">
            <canvas class="pk-stars" data-pk-stars aria-hidden="true"></canvas>
            <div class="pk-moon" aria-hidden="true"></div>

            {* Traffic in the night sky: shooting stars, rockets and UFOs. *}
            <div class="pk-flyers" aria-hidden="true">
              <i class="pk-shoot" style="--top:12%;--left:70%;--delay:0s"></i>
              <i class="pk-shoot" style="--top:6%;--left:35%;--delay:2.6s"></i>
              <i class="pk-shoot" style="--top:24%;--left:92%;--delay:4.9s"></i>
              <i class="pk-shoot" style="--top:4%;--left:55%;--delay:7.1s"></i>
              <svg class="pk-fly pk-fly--rocket-a" viewBox="0 0 80 160"><use href="#pk-rocket"/></svg>
              <svg class="pk-fly pk-fly--rocket-b" viewBox="0 0 80 160"><use href="#pk-rocket"/></svg>
              <svg class="pk-fly pk-fly--ufo-a" viewBox="0 0 140 80"><use href="#pk-ufo"/></svg>
              <svg class="pk-fly pk-fly--ufo-b" viewBox="0 0 140 80"><use href="#pk-ufo"/></svg>
            </div>

            <div class="pk-intro__copy">
              <span class="pk-kicker">Can Diversió presenta</span>
              <h1 class="pk-title" id="pk-title">
                <span>Benvinguts</span>
                <span>al parc infantil</span>
              </h1>
              <p class="pk-intro__sub">…on la diversió no té gravetat.</p>
            </div>

            {* Clouds: --side −1 drifts left, 1 drifts right as you scroll. *}
            <div class="pk-clouds" aria-hidden="true">
              <i class="pk-cloud" style="--x:-8%;--y:8%;--s:1.5;--side:-1;--d:.9"></i>
              <i class="pk-cloud" style="--x:58%;--y:2%;--s:1.6;--side:1;--d:1"></i>
              <i class="pk-cloud" style="--x:-14%;--y:40%;--s:1.9;--side:-1;--d:1.2"></i>
              <i class="pk-cloud" style="--x:52%;--y:36%;--s:2;--side:1;--d:1.15"></i>
              <i class="pk-cloud" style="--x:18%;--y:22%;--s:1.4;--side:-1;--d:.7"></i>
              <i class="pk-cloud" style="--x:36%;--y:52%;--s:1.7;--side:1;--d:.8"></i>
              <i class="pk-cloud" style="--x:-6%;--y:70%;--s:2.1;--side:-1;--d:1.3"></i>
              <i class="pk-cloud" style="--x:48%;--y:72%;--s:2.2;--side:1;--d:1.25"></i>
              <i class="pk-cloud" style="--x:24%;--y:84%;--s:2;--side:-1;--d:1"></i>
            </div>

            <a class="pk-hint" href="#pk-scene"><span>Fes scroll</span><i aria-hidden="true"></i></a>
          </div>
        </section>

        {* ==============================================================
           2. ESCENA — the candy planet and its launch pad
           ============================================================== *}
        <section class="pk-scene" id="pk-scene" data-pk-scene aria-label="El planeta del parc">
          <div class="pk-scene__stick">

            {* L0 — sky *}
            <div class="pk-l pk-l--sky" style="--depth:.05" aria-hidden="true">
              <i class="pk-glow"></i>
              <i class="pk-planet pk-planet--ring"></i>
              <i class="pk-planet pk-planet--small"></i>
              <i class="pk-planet pk-planet--far"></i>
            </div>

            {* L1 — far mountains in haze *}
            <svg class="pk-l pk-l--far" style="--depth:.15" viewBox="0 0 1600 900" preserveAspectRatio="xMidYMax slice" aria-hidden="true">
              <defs>
                <linearGradient id="pk-far" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#B796E8"/><stop offset="1" stop-color="#D9C4F7"/></linearGradient>
              </defs>
              <path d="M0 540Q120 430 240 500T470 440T720 500Q840 420 960 470T1220 430T1460 480T1600 450V900H0z" fill="url(#pk-far)"/>
              <path d="M0 540Q120 430 240 500T470 440T720 500Q840 420 960 470T1220 430T1460 480T1600 450" fill="none" stroke="#fff" stroke-width="3" opacity=".45"/>
            </svg>

            {* horizon haze *}
            <div class="pk-haze" aria-hidden="true"></div>

            {* L2 — rolling hills + cotton-candy forest *}
            <div class="pk-l pk-l--mid" style="--depth:.3" aria-hidden="true">
              <svg class="pk-l__art" viewBox="0 0 1600 900" preserveAspectRatio="xMidYMax slice">
                <defs>
                  <linearGradient id="pk-hill-a" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#C9A6F0"/><stop offset="1" stop-color="#8A4FBE"/></linearGradient>
                  <linearGradient id="pk-hill-b" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#E7D6FF"/><stop offset="1" stop-color="#A673D6"/></linearGradient>
                </defs>
                <path d="M0 560Q260 430 540 520T1040 480T1600 520V900H0z" fill="url(#pk-hill-b)"/>
                <path d="M0 560Q260 430 540 520T1040 480T1600 520" fill="none" stroke="#fff" stroke-width="4" opacity=".55"/>
                <path d="M0 640Q300 540 640 620T1600 600V900H0z" fill="url(#pk-hill-a)"/>
                <path d="M0 640Q300 540 640 620T1600 600" fill="none" stroke="#F3E8FF" stroke-width="3" opacity=".5"/>
              </svg>
              <div class="pk-trees">
                <i class="pk-tree" style="--x:4%;--y:34%;--s:1.4;--c:#F4A6E4"></i>
                <i class="pk-tree" style="--x:13%;--y:42%;--s:.85;--c:#C9A6F0"></i>
                <i class="pk-tree" style="--x:21%;--y:38%;--s:1.05;--c:#E8B4F6"></i>
                <i class="pk-tree" style="--x:30%;--y:46%;--s:.7;--c:#F7C6E8"></i>
                <i class="pk-tree" style="--x:70%;--y:45%;--s:.75;--c:#E8B4F6"></i>
                <i class="pk-tree" style="--x:79%;--y:40%;--s:1.1;--c:#C9A6F0"></i>
                <i class="pk-tree" style="--x:92%;--y:32%;--s:1.55;--c:#F4A6E4"></i>
              </div>
            </div>

            {* L3 — the brick runway and the launch pad *}
            <div class="pk-l pk-l--pad" style="--depth:.5">
              <svg class="pk-l__art" viewBox="0 0 1600 900" preserveAspectRatio="xMidYMax slice" aria-hidden="true">
                <defs>
                  <linearGradient id="pk-road" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#8A5BE0"/><stop offset="1" stop-color="#4A1F9A"/></linearGradient>
                  <pattern id="pk-bricks" width="40" height="20" patternUnits="userSpaceOnUse">
                    <rect width="40" height="20" fill="url(#pk-road)"/>
                    <path d="M0 10h40M20 0v10M0 10v10M40 10v10" stroke="#C3A2FF" stroke-width="1.6" opacity=".5"/>
                  </pattern>
                  <linearGradient id="pk-road-shade" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#E7D6FF" stop-opacity=".55"/><stop offset=".35" stop-color="#E7D6FF" stop-opacity="0"/></linearGradient>
                </defs>
                <path d="M740 600h120l330 300H410z" fill="url(#pk-bricks)"/>
                <path d="M740 600h120l330 300H410z" fill="url(#pk-road-shade)"/>
                <path d="M740 600 410 900M860 600l330 300" stroke="#F3E8FF" stroke-width="5" opacity=".7"/>
                <circle class="pk-runway" style="--i:0" cx="740" cy="600" r="3.0"/><circle class="pk-runway" style="--i:0" cx="860" cy="600" r="3.0"/><circle class="pk-runway" style="--i:1" cx="699" cy="638" r="3.6"/><circle class="pk-runway" style="--i:1" cx="901" cy="638" r="3.6"/><circle class="pk-runway" style="--i:2" cx="658" cy="675" r="4.2"/><circle class="pk-runway" style="--i:2" cx="942" cy="675" r="4.2"/><circle class="pk-runway" style="--i:3" cx="616" cy="712" r="4.9"/><circle class="pk-runway" style="--i:3" cx="984" cy="712" r="4.9"/><circle class="pk-runway" style="--i:4" cx="575" cy="750" r="5.5"/><circle class="pk-runway" style="--i:4" cx="1025" cy="750" r="5.5"/><circle class="pk-runway" style="--i:5" cx="534" cy="788" r="6.1"/><circle class="pk-runway" style="--i:5" cx="1066" cy="788" r="6.1"/><circle class="pk-runway" style="--i:6" cx="492" cy="825" r="6.8"/><circle class="pk-runway" style="--i:6" cx="1108" cy="825" r="6.8"/><circle class="pk-runway" style="--i:7" cx="451" cy="862" r="7.4"/><circle class="pk-runway" style="--i:7" cx="1149" cy="862" r="7.4"/><circle class="pk-runway" style="--i:8" cx="410" cy="900" r="8.0"/><circle class="pk-runway" style="--i:8" cx="1190" cy="900" r="8.0"/>
              </svg>

              <div class="pk-pad" aria-hidden="true">
                <div class="pk-pad__glow"></div>
                <div class="pk-pad__tower"><i></i><i></i><i></i></div>
                <div class="pk-pad__base"></div>
                <div class="pk-rocket">
                  <svg class="pk-rocket__flame" viewBox="0 0 40 80"><path d="M20 0C34 20 34 50 20 80 6 50 6 20 20 0z" fill="url(#pk-g-flame)"/></svg>
                  <svg class="pk-rocket__body" viewBox="0 0 80 160"><use href="#pk-rocket"/></svg>
                </div>
                <div class="pk-smoke"><i></i><i></i><i></i><i></i><i></i></div>
                <div class="pk-crew">
                  <svg class="pk-alien" viewBox="0 0 80 110"><use href="#pk-alien"/></svg>
                  <svg class="pk-alien" viewBox="0 0 80 110"><use href="#pk-alien"/></svg>
                  <svg class="pk-alien" viewBox="0 0 80 110"><use href="#pk-alien"/></svg>
                </div>
              </div>
            </div>

            {* L4 — candies (each "+" opens photos of the real park) *}
            <div class="pk-l pk-l--candy pk-candies" style="--depth:.75">
              <div class="pk-candy" style="--x:12%;--y:46%;--w:90;--r:-12deg" aria-hidden="true">
                <svg viewBox="0 0 80 200"><use href="#pk-cane"/></svg>
              </div>
              <div class="pk-candy" style="--x:85%;--y:50%;--w:70;--r:6deg" aria-hidden="true">
                <svg viewBox="0 0 100 200"><use href="#pk-lolly"/></svg>
              </div>
              <div class="pk-candy" style="--x:33%;--y:68%;--w:150;--r:-10deg">
                <svg viewBox="0 0 140 100" aria-hidden="true"><use href="#pk-crown"/></svg>
                <button class="pk-plus" type="button" data-pk-open="0" aria-label="Mira el parc infantil"></button>
              </div>
              <div class="pk-candy" style="--x:17%;--y:80%;--w:170;--r:8deg">
                <svg viewBox="0 0 120 120" aria-hidden="true"><use href="#pk-flower"/></svg>
                <button class="pk-plus" type="button" data-pk-open="1" aria-label="Mira els tobogans"></button>
              </div>
              <div class="pk-candy" style="--x:64%;--y:74%;--w:170;--r:-14deg">
                <svg viewBox="0 0 120 140" aria-hidden="true"><use href="#pk-bear"/></svg>
                <button class="pk-plus" type="button" data-pk-open="2" aria-label="Mira la zona de joc"></button>
              </div>
              <div class="pk-candy pk-candy--drops" style="--x:80%;--y:64%;--w:200;--r:0deg" aria-hidden="true">
                <svg viewBox="0 0 60 56"><use href="#pk-drop"/></svg>
                <svg viewBox="0 0 60 56"><use href="#pk-drop"/></svg>
                <svg viewBox="0 0 60 56"><use href="#pk-drop"/></svg>
                <svg viewBox="0 0 60 56"><use href="#pk-drop"/></svg>
                <svg viewBox="0 0 60 56"><use href="#pk-drop"/></svg>
              </div>
              <div class="pk-candy" style="--x:89%;--y:84%;--w:130;--r:20deg">
                <svg viewBox="0 0 100 200" aria-hidden="true"><use href="#pk-lolly"/></svg>
                <button class="pk-plus" type="button" data-pk-open="3" aria-label="Mira els tobogans"></button>
              </div>
            </div>

            {* L5 — foreground grass, soft-focus, for depth *}
            <svg class="pk-l pk-l--grass" style="--depth:1" viewBox="0 0 1600 900" preserveAspectRatio="xMidYMax slice" aria-hidden="true">
              <defs>
                <linearGradient id="pk-grass" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#C9A6F0"/><stop offset="1" stop-color="#5B2D8C"/></linearGradient>
              </defs>
              <path d="M111 900Q112 809 88 748Q119 824 134 900zM209 900Q216 782 216 703Q218 802 222 900zM-10 900Q-13 773 -36 689Q-8 794 3 900zM160 900Q160 724 145 606Q164 753 174 900zM245 900Q254 709 248 581Q258 740 267 900zM397 900Q405 822 393 770Q410 835 422 900zM35 900Q51 813 69 755Q51 828 52 900zM48 900Q56 755 49 658Q61 779 71 900zM215 900Q214 820 197 767Q218 833 227 900zM271 900Q281 774 286 690Q283 795 288 900zM167 900Q184 790 195 717Q186 809 192 900zM77 900Q96 756 117 659Q96 780 98 900zM287 900Q292 792 270 720Q299 810 315 900zM157 900Q164 733 163 621Q166 761 171 900zM-15 900Q-1 744 3 640Q2 770 9 900zM354 900Q367 788 373 714Q370 807 377 900zM222 900Q246 771 271 684Q246 792 248 900zM182 900Q193 744 205 641Q194 770 195 900zM252 900Q260 703 248 571Q265 736 277 900zM144 900Q149 744 147 640Q151 770 156 900zM47 900Q60 813 75 755Q60 828 60 900zM28 900Q46 797 67 728Q46 814 46 900zM5 900Q25 771 46 686Q25 793 26 900zM332 900Q338 719 334 599Q342 749 349 900zM124 900Q129 717 110 594Q136 747 152 900zM50 900Q57 799 56 731Q60 816 65 900zM233 900Q237 795 233 725Q240 812 245 900zM129 900Q147 757 158 661Q150 781 156 900zM195 900Q196 750 171 650Q203 775 218 900zM363 900Q383 730 400 616Q384 758 389 900zM146 900Q156 778 163 696Q157 798 159 900zM-0 900Q-1 820 -20 766Q4 833 15 900zM124 900Q121 821 102 769Q126 834 136 900zM18 900Q34 782 55 704Q32 802 31 900zM242 900Q247 809 238 749Q250 824 258 900zM127 900Q152 813 180 754Q152 827 153 900zM178 900Q175 767 153 678Q181 789 192 900zM118 900Q123 795 104 724Q129 812 143 900zM-20 900Q-18 708 -38 580Q-12 740 0 900zM209 900Q230 825 257 774Q230 837 229 900zM352 900Q357 740 349 634Q360 767 368 900zM43 900Q60 731 76 618Q61 759 64 900zM113 900Q137 800 164 733Q137 817 138 900zM343 900Q361 726 374 611Q363 755 368 900zM71 900Q68 763 42 671Q75 786 89 900zM-16 900Q-3 793 8 721Q-2 811 0 900zM387 900Q413 772 440 686Q413 793 414 900zM392 900Q394 782 378 703Q398 802 408 900zM56 900Q76 802 99 737Q76 819 78 900zM339 900Q357 768 374 679Q358 790 361 900zM4 900Q24 745 40 641Q26 771 31 900zM303 900Q317 768 333 680Q317 790 317 900zM113 900Q124 727 118 612Q129 756 140 900zM145 900Q149 709 130 581Q155 741 168 900zM23 900Q43 809 60 748Q45 824 49 900zM30 900Q48 724 57 606Q51 753 58 900zM127 900Q123 759 95 665Q129 782 141 900zM397 900Q418 746 442 644Q417 772 417 900zM158 900Q164 718 148 597Q170 748 183 900zM83 900Q93 791 98 718Q95 809 99 900zM87 900Q104 775 127 692Q103 796 101 900zM125 900Q145 770 168 684Q145 792 146 900zM155 900Q166 712 168 587Q169 744 175 900zM201 900Q203 826 185 776Q208 838 220 900zM-26 900Q-19 727 -20 612Q-16 756 -11 900zM290 900Q300 758 301 663Q302 782 308 900zM218 900Q226 729 229 615Q227 758 231 900zM77 900Q90 793 90 722Q93 811 102 900zM214 900Q226 732 223 620Q230 760 240 900zM239 900Q254 764 265 674Q256 787 260 900z" fill="url(#pk-grass)"/>
              <path d="M1369 900Q1390 761 1414 668Q1389 784 1389 900zM1474 900Q1482 718 1468 596Q1488 748 1501 900zM1413 900Q1417 709 1397 582Q1424 741 1439 900zM1227 900Q1227 772 1213 687Q1231 794 1240 900zM1200 900Q1222 744 1244 639Q1222 770 1224 900zM1237 900Q1239 738 1219 630Q1246 765 1259 900zM1561 900Q1579 706 1605 577Q1578 738 1576 900zM1341 900Q1363 767 1382 678Q1365 789 1369 900zM1241 900Q1247 774 1238 689Q1252 795 1261 900zM1254 900Q1255 788 1228 713Q1262 807 1278 900zM1418 900Q1420 773 1410 688Q1423 794 1430 900zM1448 900Q1466 763 1493 672Q1464 786 1461 900zM1520 900Q1521 706 1508 576Q1525 738 1534 900zM1189 900Q1189 730 1168 616Q1194 758 1206 900zM1353 900Q1360 713 1346 589Q1366 744 1378 900zM1235 900Q1251 712 1262 587Q1252 743 1256 900zM1208 900Q1218 821 1213 768Q1222 834 1231 900zM1201 900Q1219 710 1236 583Q1220 741 1223 900zM1210 900Q1226 720 1246 600Q1225 750 1223 900zM1369 900Q1390 785 1414 709Q1390 804 1390 900zM1288 900Q1292 812 1277 753Q1297 826 1308 900zM1222 900Q1221 808 1204 746Q1225 823 1235 900zM1305 900Q1312 790 1300 716Q1318 808 1329 900zM1391 900Q1388 806 1361 743Q1395 821 1409 900zM1278 900Q1291 826 1294 777Q1295 838 1302 900zM1250 900Q1254 768 1232 680Q1261 790 1277 900zM1530 900Q1548 774 1567 689Q1549 795 1550 900zM1341 900Q1365 764 1392 674Q1364 787 1364 900zM1319 900Q1334 723 1342 605Q1336 753 1342 900zM1352 900Q1349 784 1328 707Q1354 804 1365 900zM1203 900Q1203 735 1184 624Q1208 762 1219 900zM1204 900Q1221 722 1231 603Q1224 752 1230 900zM1296 900Q1303 797 1301 729Q1306 815 1312 900zM1241 900Q1260 772 1286 686Q1259 793 1257 900zM1600 900Q1619 759 1645 665Q1618 783 1616 900zM1310 900Q1313 783 1307 705Q1316 803 1322 900zM1381 900Q1389 765 1389 674Q1391 787 1396 900zM1175 900Q1180 795 1174 725Q1183 812 1189 900zM1190 900Q1192 825 1177 775Q1197 838 1207 900zM1426 900Q1441 761 1450 669Q1444 784 1450 900zM1486 900Q1491 717 1481 595Q1495 748 1504 900zM1601 900Q1617 809 1625 749Q1619 824 1625 900zM1186 900Q1202 723 1209 605Q1205 752 1212 900zM1496 900Q1503 726 1505 609Q1505 755 1510 900zM1389 900Q1410 723 1428 605Q1411 752 1414 900zM1426 900Q1442 716 1452 593Q1444 746 1448 900zM1274 900Q1278 824 1270 773Q1281 837 1288 900zM1216 900Q1229 723 1236 604Q1231 752 1237 900zM1446 900Q1444 742 1416 637Q1451 769 1465 900zM1521 900Q1532 734 1534 623Q1535 761 1541 900zM1458 900Q1464 820 1450 766Q1470 833 1482 900zM1201 900Q1206 795 1189 724Q1212 812 1225 900zM1496 900Q1503 705 1496 575Q1507 738 1515 900zM1379 900Q1394 742 1400 636Q1396 768 1403 900zM1456 900Q1457 818 1443 764Q1461 832 1470 900zM1496 900Q1495 790 1468 716Q1502 808 1518 900zM1195 900Q1211 794 1222 724Q1213 812 1218 900zM1467 900Q1476 791 1474 719Q1480 809 1487 900zM1372 900Q1378 813 1361 755Q1384 828 1398 900zM1604 900Q1609 710 1607 583Q1612 742 1617 900zM1531 900Q1535 706 1522 577Q1540 738 1550 900zM1265 900Q1274 709 1279 581Q1276 741 1280 900zM1229 900Q1234 762 1213 670Q1241 785 1256 900zM1528 900Q1546 764 1557 673Q1548 787 1554 900zM1272 900Q1270 715 1244 591Q1277 746 1292 900zM1172 900Q1177 766 1166 677Q1181 788 1191 900zM1233 900Q1250 785 1269 708Q1250 804 1250 900zM1168 900Q1172 733 1150 622Q1179 761 1193 900zM1574 900Q1583 738 1571 630Q1588 765 1601 900zM1330 900Q1346 778 1351 697Q1349 799 1358 900z" fill="url(#pk-grass)"/>
            </svg>

            {* Floating sparkles *}
            <div class="pk-sparkles" aria-hidden="true">
              <i style="--x:18%;--y:30%;--d:0s"></i><i style="--x:42%;--y:22%;--d:1.2s"></i>
              <i style="--x:63%;--y:35%;--d:2.1s"></i><i style="--x:84%;--y:24%;--d:.6s"></i>
              <i style="--x:28%;--y:55%;--d:2.8s"></i><i style="--x:74%;--y:58%;--d:1.6s"></i>
              <i style="--x:52%;--y:48%;--d:3.4s"></i><i style="--x:8%;--y:60%;--d:2.4s"></i>
            </div>

            {* Exit: clouds rise and become the next section's sky *}
            <div class="pk-exit" aria-hidden="true">
              <i class="pk-cloud pk-cloud--exit" style="--x:-10%;--y:-18%;--s:1.6"></i>
              <i class="pk-cloud pk-cloud--exit" style="--x:22%;--y:-26%;--s:1.9"></i>
              <i class="pk-cloud pk-cloud--exit" style="--x:58%;--y:-20%;--s:1.7"></i>
              <i class="pk-cloud pk-cloud--exit" style="--x:80%;--y:-12%;--s:1.4"></i>
            </div>
          </div>
        </section>

        <section class="pk-packs" id="pk-packs" aria-labelledby="pk-packs-title">
          <div class="pk-wrap">
            <span class="pk-kicker pk-kicker--dark" data-cd-reveal>Paquets d’aniversari</span>
            <h2 class="pk-h2" id="pk-packs-title" data-cd-reveal>La festa la poses tu.<br>La diversió, nosaltres.</h2>
            <p class="pk-lead" data-cd-reveal>Tria entre tres festes al parc. Preus per nen/a.</p>
            <div class="pk-packgrid">
              <article class="pk-pack" style="--bg:#F7C6E8;--ink:#B4428F;--fill:#FFF0FA;--cd-d:0.00s" data-cd-reveal>
                <a class="pk-pack__card" href="tel:+34621195398" aria-label="Reserva Mini Diversió al 621 19 53 98">
                  <span class="pk-pack__word"><span>Mini</span><span>Diversió</span></span>
                  <span class="pk-pack__props" aria-hidden="true">
                    <svg style="--px:-46%;--py:-58%;--pr:-14deg;--pd:0s"><use href="#pk-balloon"/></svg>
                    <svg style="--px:46%;--py:-54%;--pr:12deg;--pd:.05s"><use href="#pk-cake"/></svg>
                    <svg style="--px:45%;--py:50%;--pr:-8deg;--pd:.1s"><use href="#pk-star"/></svg>
                  </span>
                </a>
                <h3 class="pk-pack__title">Mini Diversió</h3>
                <p class="pk-pack__duration">90 minuts d’entrada al parc</p>
                <div class="pk-pack__tariffs"><div><span>Dimarts a dijous</span><strong>15,95 €</strong></div><div><span>Divendres a diumenge i festius</span><strong>17,95 €</strong></div></div>
                <h4>Què inclou el menú?</h4>
                <ul class="pk-pack__menu"><li>Una ampolla d’aigua petita per nen/a.</li><li>Un biquini de Nocilla.</li><li>Una bossa de patates xips.</li></ul>
                <a class="pk-btn" href="tel:+34621195398">Reserva el pack</a>
              </article>
              <article class="pk-pack" style="--bg:#BFE6FF;--ink:#0E6FB5;--fill:#F2FAFF;--cd-d:0.08s" data-cd-reveal>
                <a class="pk-pack__card" href="tel:+34621195398" aria-label="Reserva Súper Diversió al 621 19 53 98">
                  <span class="pk-pack__word"><span>Súper</span><span>Diversió</span></span>
                  <span class="pk-pack__props" aria-hidden="true">
                    <svg style="--px:-46%;--py:-58%;--pr:-14deg;--pd:0s"><use href="#pk-drink"/></svg>
                    <svg style="--px:46%;--py:-54%;--pr:12deg;--pd:.05s"><use href="#pk-star"/></svg>
                    <svg style="--px:45%;--py:50%;--pr:-8deg;--pd:.1s"><use href="#pk-balloon"/></svg>
                  </span>
                </a>
                <h3 class="pk-pack__title">Súper Diversió</h3>
                <p class="pk-pack__duration">120 minuts d’entrada al parc</p>
                <div class="pk-pack__tariffs"><div><span>Dimarts a dijous</span><strong>20,95 €</strong></div><div><span>Divendres a diumenge i festius</span><strong>23,45 €</strong></div></div>
                <h4>Què inclou el menú?</h4>
                <ul class="pk-pack__menu"><li>Una beguda a escollir: aigua, sucs, Trina, Coca-Cola, Fanta, Aquarius o Nestea.</li><li>Un biquini de pernil i formatge.</li><li>6 unitats de crispetes de pollastre.</li><li>Una bossa de llaminadures.</li></ul>
                <a class="pk-btn" href="tel:+34621195398">Reserva el pack</a>
              </article>
              <article class="pk-pack" style="--bg:#E6F7A8;--ink:#6B8E12;--fill:#FAFFE6;--cd-d:0.16s" data-cd-reveal>
                <a class="pk-pack__card" href="tel:+34621195398" aria-label="Reserva Festa Diversió al 621 19 53 98">
                  <span class="pk-pack__word"><span>Festa</span><span>Diversió</span></span>
                  <span class="pk-pack__props" aria-hidden="true">
                    <svg style="--px:-46%;--py:-58%;--pr:-14deg;--pd:0s"><use href="#pk-cake"/></svg>
                    <svg style="--px:46%;--py:-54%;--pr:12deg;--pd:.05s"><use href="#pk-drink"/></svg>
                    <svg style="--px:45%;--py:50%;--pr:-8deg;--pd:.1s"><use href="#pk-star"/></svg>
                  </span>
                </a>
                <h3 class="pk-pack__title">Festa Diversió</h3>
                <p class="pk-pack__duration">150 minuts d’entrada al parc</p>
                <div class="pk-pack__tariffs"><div><span>Dimarts a dijous</span><strong>23,95 €</strong></div><div><span>Divendres a diumenge i festius</span><strong>27,95 €</strong></div></div>
                <h4>Què inclou el menú?</h4>
                <ul class="pk-pack__menu"><li>Una beguda a escollir: aigua, sucs, Trina, Coca-Cola, Fanta, Aquarius o Nestea.</li><li>Una hamburguesa de pollastre i formatge.</li><li>Una bossa de patates fregides.</li><li>Un tros de brownie per nen/a.</li><li>Una bossa de llaminadures.</li></ul>
                <a class="pk-btn" href="tel:+34621195398">Reserva el pack</a>
              </article>
            </div>
          </div>
        </section>

        <section class="pk-prices" id="pk-prices" aria-labelledby="pk-prices-title">
          <div class="pk-wrap">
            <span class="pk-kicker pk-kicker--dark" data-cd-reveal>Preus</span>
            <h2 class="pk-h2" id="pk-prices-title" data-cd-reveal>Tria el teu temps de vol</h2>
            <div class="pk-prices__bar" data-cd-reveal>
              <p class="pk-lead">Entrades al parc infantil d’1 hora, segons l’edat i el dia.</p>
              <div class="pk-arrows"><button class="pk-arrow" type="button" data-pk-slide="-1" aria-label="Preus anteriors">‹</button><button class="pk-arrow" type="button" data-pk-slide="1" aria-label="Més preus">›</button></div>
            </div>
          </div>
          <div class="pk-track" data-pk-track tabindex="0" aria-label="Preus del parc infantil">
            <div class="pk-track__row">
              <article class="pk-price"><ul class="pk-tags"><li>De 3 a 12 anys</li><li class="is-fav">Dies laborables</li></ul><svg class="pk-price__art" viewBox="0 0 120 140" aria-hidden="true"><use href="#pk-star"/></svg><h3>Parc infantil · 1 hora</h3><p class="pk-price__amount"><b>7,90</b> €</p><a class="pk-btn pk-btn--block" href="tel:+34621195398">Reserva +</a></article>
              <article class="pk-price"><ul class="pk-tags"><li>De 3 a 12 anys</li><li class="is-fav">Dies festius</li></ul><svg class="pk-price__art" viewBox="0 0 120 140" aria-hidden="true"><use href="#pk-rocket"/></svg><h3>Parc infantil · 1 hora</h3><p class="pk-price__amount"><b>9,90</b> €</p><a class="pk-btn pk-btn--block" href="tel:+34621195398">Reserva +</a></article>
              <article class="pk-price"><ul class="pk-tags"><li>De 0 a 2 anys</li><li class="is-fav">Dies laborables</li></ul><svg class="pk-price__art" viewBox="0 0 120 140" aria-hidden="true"><use href="#pk-bear"/></svg><h3>Parc infantil · 1 hora</h3><p class="pk-price__amount"><b>4</b> €</p><a class="pk-btn pk-btn--block" href="tel:+34621195398">Reserva +</a></article>
              <article class="pk-price"><ul class="pk-tags"><li>De 0 a 2 anys</li><li class="is-fav">Dies festius</li></ul><svg class="pk-price__art" viewBox="0 0 120 140" aria-hidden="true"><use href="#pk-crown"/></svg><h3>Parc infantil · 1 hora</h3><p class="pk-price__amount"><b>6</b> €</p><a class="pk-btn pk-btn--block" href="tel:+34621195398">Reserva +</a></article>
            </div>
          </div>
          <div class="pk-wrap"><p class="pk-prices__note"><strong>Seguretat al parc:</strong> mitjons antilliscants obligatoris. Els menors de 3 anys han d’anar acompanyats d’una persona adulta.</p></div>
        </section>

        <section class="pk-book" id="pk-reserva" aria-labelledby="pk-book-title">
          <div class="pk-wrap">
            <span class="pk-kicker" data-cd-reveal>Reserva</span>
            <h2 class="pk-h2" id="pk-book-title" data-cd-reveal>Prepara el teu enlairament</h2>
            <p class="pk-book__intro" data-cd-reveal>Truca’ns per reservar una visita al parc o una festa d’aniversari.</p>
            <aside class="pk-ticket" data-cd-reveal>
              <svg class="pk-ticket__rocket" viewBox="0 0 80 160" aria-hidden="true"><use href="#pk-rocket"/></svg>
              <span class="pk-ticket__label">Can Diversió</span>
              <h3 class="pk-ticket__plan">T’hi esperem!</h3>
              <dl><div><dt>Dimarts a divendres laborables</dt><dd>16:00–21:00</dd></div><div><dt>Dissabte i diumenge</dt><dd>11:00–22:00</dd></div><div><dt>On som</dt><dd>Carrer de la Tècnica, 3, Les Preses</dd></div></dl>
              <a class="pk-btn pk-btn--launch" href="tel:+34621195398">Truca al 621 19 53 98</a><p class="pk-ticket__note">Consultes: <a href="mailto:lespreses26@gmail.com">lespreses26@gmail.com</a></p>
            </aside>
          </div>
        </section>

        {* ==============================================================
           Photo lightbox for the "+" hotspots
           ============================================================== *}
        <div class="pk-lightbox" data-pk-lightbox role="dialog" aria-modal="true"
             aria-label="Fotos del parc infantil" hidden>
          <button class="pk-lightbox__close" type="button" data-pk-close aria-label="Tanca">×</button>
          <button class="pk-lightbox__nav pk-lightbox__nav--prev" type="button" data-pk-prev aria-label="Foto anterior">‹</button>
          <figure class="pk-lightbox__fig">
            <img data-pk-img src="" alt="">
            <figcaption data-pk-cap></figcaption>
          </figure>
          <button class="pk-lightbox__nav pk-lightbox__nav--next" type="button" data-pk-next aria-label="Foto següent">›</button>
          <template data-pk-photos>
            <a href="{$cdImg}parc-boles-720.webp" data-cap="El parc infantil"></a>
            <a href="{$cdImg}parc-still-1-464.webp" data-cap="Els tobogans"></a>
            <a href="{$cdImg}parc-still-2-464.webp" data-cap="La zona de joc"></a>
            <a href="{$cdImg}parc-jungla-1000.webp" data-cap="Els tobogans i la piscina de boles"></a>
          </template>
        </div>

      </div>

      {hook h="displayContentWrapperBottom"}
    </div>
  {/block}

  {block name='right_column'}{/block}
{/block}
