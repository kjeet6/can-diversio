/* ==========================================================================
   Can Diversió — QUI SOM behaviour (cms page 6)
   Markup: templates/cms/page-6.tpl · Styles: assets/css/cd-quisom.css

     • Reveals: [data-cd-reveal] rise + un-blur when they enter the viewport.
     • Nivell 1: vertical scroll drives a side-scrolling pixel level. The
       world slides left, the hero runs (2-frame walk), hops under each star
       block, and coins it passes add to the score with a "+100" pop.

   Writes only --wx / --lp / --jy / --face custom properties, a frame
   attribute and a few state classes; one rAF-throttled scroll handler.
   ========================================================================== */

(function () {
  'use strict';

  var page = document.querySelector('.cd-qs');
  if (!page) { return; }

  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  function clamp01(v) { return v < 0 ? 0 : (v > 1 ? 1 : v); }

  /* ---- Reveals ------------------------------------------------------------ */

  var revealEls = page.querySelectorAll('[data-cd-reveal]');
  if ('IntersectionObserver' in window && !reduceMotion) {
    var revealObs = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-in');
          revealObs.unobserve(entry.target);
        }
      });
    }, { rootMargin: '0px 0px -8% 0px', threshold: 0.1 });
    revealEls.forEach(function (el) { revealObs.observe(el); });
  } else {
    revealEls.forEach(function (el) { el.classList.add('is-in'); });
  }

  /* ---- Smooth scroll + section hand-over --------------------------------- */

  if (!reduceMotion && typeof window.Lenis === 'function') {
    var lenis = new window.Lenis({ duration: 1.15, smoothWheel: true, wheelMultiplier: .9 });
    var raf = function (time) {
      lenis.raf(time);
      window.requestAnimationFrame(raf);
    };
    window.requestAnimationFrame(raf);
  }

  var sections = Array.prototype.slice.call(page.querySelectorAll('[data-qs-sec]'));
  function handOver() {
    var vh = window.innerHeight;
    for (var i = 0; i < sections.length; i++) {
      var r = sections[i].getBoundingClientRect();
      // Entering: top goes from the bottom edge (0) to 25% from the top (1).
      var e = i === 0 ? 1 : clamp01((vh - r.top) / (vh * 0.75));
      // Leaving: bottom goes from the bottom edge (0) to the top (1). Long,
      // sticky sections only start leaving once their last screen is up.
      var l = clamp01((vh - r.bottom) / vh);
      sections[i].style.setProperty('--e', e.toFixed(3));
      sections[i].style.setProperty('--l', l.toFixed(3));
    }
  }

  if (!reduceMotion) {
    var hoTick = false;
    window.addEventListener('scroll', function () {
      if (hoTick) { return; }
      hoTick = true;
      window.requestAnimationFrame(function () { hoTick = false; handOver(); });
    }, { passive: true });
    window.addEventListener('resize', handOver, { passive: true });
    handOver();
  }

  /* ---- Nivell 1 ------------------------------------------------------------ */

  var level = page.querySelector('[data-qs-level]');
  if (!level || reduceMotion) { return; }

  var stage = level.querySelector('.qs-level__stick');
  var world = level.querySelector('[data-qs-world]');
  var player = level.querySelector('[data-qs-player]');
  var scoreEl = level.querySelector('[data-qs-score]');
  var coinsEl = level.querySelector('[data-qs-coins]');
  var blocks = Array.prototype.slice.call(world.querySelectorAll('[data-qs-jump]'));
  var coins = Array.prototype.slice.call(world.querySelectorAll('[data-qs-coin]'));

  var top = 0;
  var len = 1;
  var maxShift = 0;
  var tile = 40;
  var playerX = 0;      // player's centre, in viewport px (it never moves on screen)
  var blockX = [];
  var blockY = [];
  var coinX = [];

  function measure() {
    top = level.getBoundingClientRect().top + window.pageYOffset;
    len = Math.max(1, level.offsetHeight - window.innerHeight);
    maxShift = Math.max(0, world.offsetWidth - window.innerWidth);
    tile = parseFloat(getComputedStyle(player).width) / 1.7 || 40;
    playerX = player.offsetLeft + player.offsetWidth / 2;
    // SVG elements have no offsetLeft: measure against the world's box.
    var origin = world.getBoundingClientRect().left;
    var centre = function (el) {
      var r = el.getBoundingClientRect();
      return r.left - origin + r.width / 2;
    };
    blockX = blocks.map(centre);
    blockY = blocks.map(function (b) { return parseFloat(b.style.getPropertyValue('--y')) || 3; });
    coinX = coins.map(centre);
  }

  var lastWx = 0;
  var stride = 0;
  var frame = 'a';
  var got = coins.map(function () { return false; });
  var hit = blocks.map(function () { return false; });

  function pop(coin, x) {
    var el = document.createElement('span');
    el.className = 'qs-pop';
    el.textContent = '+100';
    el.style.left = (x - 20) + 'px';
    el.style.bottom = getComputedStyle(coin).bottom;
    world.appendChild(el);
    window.setTimeout(function () { el.remove(); }, 900);
  }

  function update() {
    var y = window.pageYOffset;
    var p = clamp01((y - top) / len);
    var wx = p * maxShift;
    world.style.setProperty('--wx', wx.toFixed(1));
    stage.style.setProperty('--lp', p.toFixed(4));

    var hero = wx + playerX;          // player position in world px

    // Hop: an arc centred on each block, peaking just under it.
    var jy = 0;
    var radius = tile * 1.8;
    for (var b = 0; b < blocks.length; b++) {
      var d = Math.abs(hero - blockX[b]);
      if (d < radius) {
        var peak = Math.max(tile * .8, (blockY[b] - 1.75) * tile);
        jy = Math.max(jy, peak * (1 - (d / radius) * (d / radius)));
        if (d < tile * .35 && !hit[b]) {
          hit[b] = true;
          blocks[b].classList.remove('is-hit');
          void blocks[b].offsetWidth;
          blocks[b].classList.add('is-hit');
        }
      } else if (hit[b] && d > radius) {
        hit[b] = false;
      }
    }

    // Coins: collected once the hero has passed them; given back if you
    // scroll back past them, so the count always matches the position.
    var count = 0;
    for (var c = 0; c < coins.length; c++) {
      var has = hero > coinX[c];
      if (has && !got[c]) { pop(coins[c], coinX[c]); }
      if (has !== got[c]) {
        got[c] = has;
        coins[c].classList.toggle('is-got', has);
      }
      if (has) { count++; }
    }

    // Walk cycle: swap frames every ~third of a tile travelled.
    var moved = wx - lastWx;
    lastWx = wx;
    stride += Math.abs(moved);
    if (stride > tile * .35) {
      stride = 0;
      frame = frame === 'a' ? 'b' : 'a';
    }
    player.setAttribute('data-frame', jy > 2 ? 'j' : frame);
    if (moved !== 0) { player.style.setProperty('--face', moved < 0 ? '-1' : '1'); }
    player.style.setProperty('--jy', jy.toFixed(1));

    coinsEl.textContent = ('0' + count).slice(-2);
    scoreEl.textContent = ('000000' + (count * 100 + Math.round(p * 5000))).slice(-6);
    level.classList.toggle('is-clear', p > 0.97);
  }

  var ticking = false;
  function onScroll() {
    if (ticking) { return; }
    ticking = true;
    window.requestAnimationFrame(function () {
      ticking = false;
      update();
    });
  }

  player.setAttribute('data-frame', 'a');
  measure();
  update();
  window.addEventListener('scroll', onScroll, { passive: true });
  window.addEventListener('resize', function () { measure(); update(); }, { passive: true });
  window.addEventListener('load', function () { measure(); update(); });
}());
