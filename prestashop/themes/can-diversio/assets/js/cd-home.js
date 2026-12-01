/* ==========================================================================
   Can Diversió — home page scroll engine
   --------------------------------------------------------------------------
   Deliberately dependency free. GSAP + ScrollTrigger would add ~70 KB gzipped
   and a third-party request for effects this page can express with one
   IntersectionObserver and one requestAnimationFrame loop.

   Contract with cd-home.css — this file only ever:
     • toggles .is-in on [data-cd-reveal]
     • writes the custom properties --cd-p, --cd-y and --cd-shift
     • toggles .is-lit on intro words
   It never writes width/height/top/left, so scrolling never triggers layout.
   ========================================================================== */

(function () {
  'use strict';

  var root = document.documentElement;
  var home = document.querySelector('.cd-home');
  if (!home) { return; }

  var reduceMotionQuery = window.matchMedia('(prefers-reduced-motion: reduce)');
  var desktopQuery = window.matchMedia('(min-width: 992px)');

  var prefersReducedMotion = reduceMotionQuery.matches;

  /* ------------------------------------------------------------------------
     1. Reveals — cheap, works on every breakpoint, survives reduced motion
        (the CSS simply shows everything, the observer still fires).
     ------------------------------------------------------------------------ */

  var revealTargets = home.querySelectorAll('[data-cd-reveal]');

  if ('IntersectionObserver' in window) {
    var revealObserver = new IntersectionObserver(function (entries) {
      for (var i = 0; i < entries.length; i++) {
        if (entries[i].isIntersecting) {
          entries[i].target.classList.add('is-in');
          revealObserver.unobserve(entries[i].target);
        }
      }
    }, { rootMargin: '0px 0px -12% 0px', threshold: 0.12 });

    for (var r = 0; r < revealTargets.length; r++) {
      revealObserver.observe(revealTargets[r]);
    }
  } else {
    for (var rf = 0; rf < revealTargets.length; rf++) {
      revealTargets[rf].classList.add('is-in');
    }
  }

  /* ------------------------------------------------------------------------
     2. Hero video
        Loaded late and only when it is worth it: never on a metered or slow
        connection, never when the user asked for reduced motion, and never
        before the rest of the page has finished loading — the hero poster is
        already painted by then, so this costs nothing visually.
     ------------------------------------------------------------------------ */

  var heroVideo = home.querySelector('[data-cd-video]');

  function connectionAllowsVideo() {
    var c = navigator.connection || navigator.mozConnection || navigator.webkitConnection;
    if (!c) { return true; }
    if (c.saveData) { return false; }
    return !/(^|\b)(slow-2g|2g|3g)$/.test(c.effectiveType || '');
  }

  function startHeroVideo() {
    if (!heroVideo || prefersReducedMotion || !connectionAllowsVideo()) { return; }

    var sources = heroVideo.querySelectorAll('source[data-src]');
    for (var i = 0; i < sources.length; i++) {
      sources[i].setAttribute('src', sources[i].getAttribute('data-src'));
      sources[i].removeAttribute('data-src');
    }

    heroVideo.setAttribute('preload', 'auto');
    heroVideo.load();

    var playing = heroVideo.play();
    if (playing && typeof playing.catch === 'function') {
      // Autoplay refused (low power mode, for instance). The poster stays up,
      // which is a perfectly good hero — nothing else to do.
      playing.catch(function () {});
    }

    heroVideo.addEventListener('playing', function () {
      heroVideo.classList.add('is-playing');
    }, { once: true });
  }

  function whenIdle(fn) {
    if ('requestIdleCallback' in window) {
      window.requestIdleCallback(fn, { timeout: 2200 });
    } else {
      window.setTimeout(fn, 900);
    }
  }

  if (document.readyState === 'complete') {
    whenIdle(startHeroVideo);
  } else {
    window.addEventListener('load', function () { whenIdle(startHeroVideo); }, { once: true });
  }

  // Do not keep decoding frames for a video nobody is looking at.
  if (heroVideo && 'IntersectionObserver' in window) {
    new IntersectionObserver(function (entries) {
      for (var i = 0; i < entries.length; i++) {
        if (entries[i].isIntersecting) {
          if (heroVideo.readyState > 0) {
            var p = heroVideo.play();
            if (p && typeof p.catch === 'function') { p.catch(function () {}); }
          }
        } else if (!heroVideo.paused) {
          heroVideo.pause();
        }
      }
    }, { threshold: 0.1 }).observe(heroVideo);
  }

  var hero = home.querySelector('.cd-hero');

  /* Hero physics: the brand mark follows the cursor and tilts in 3D, then
     shrinks away as the visitor moves toward the park page.
     Writes transforms directly, one rAF loop, paused while the hero is off
     screen. Fine pointers only for the chase; scroll effects everywhere. */
  if (hero && !prefersReducedMotion) {
    var heroMark = hero.querySelector('.cd-hero__mark');
    var finePointer = window.matchMedia('(pointer: fine)').matches;

    // Under-damped spring.
    function spring(k, c) { return { x: 0, v: 0, t: 0, k: k, c: c }; }
    function step(sp, dt) {
      sp.v += (sp.k * (sp.t - sp.x) - sp.c * sp.v) * dt;
      sp.x += sp.v * dt;
    }

    // How far the mark travels, as a share of the cursor's offset from centre.
    var REACH = 0.4;
    var mark = { x: spring(40, 8), y: spring(40, 8) };
    var heroH = 1;
    function measureHero() {
      heroH = hero.getBoundingClientRect().height || 1;
    }

    measureHero();
    window.addEventListener('resize', measureHero, { passive: true });

    // Tracked on window, not the hero: the fixed MENÚ/RESERVA bar sits on top
    // of the hero and would otherwise fire pointerleave and snap everything
    // back to the centre.
    if (finePointer) {
      window.addEventListener('pointermove', function (e) {
        var box = hero.getBoundingClientRect();
        if (e.clientY > box.bottom) { return; }
        var mx = e.clientX - box.left - box.width / 2;
        var my = e.clientY - box.top - box.height / 2;
        mark.x.t = mx * REACH;
        mark.y.t = my * REACH;
      });
      document.documentElement.addEventListener('pointerleave', function () {
        mark.x.t = mark.y.t = 0;
      });
    }

    var last = 0;
    var running = false;
    function start() {
      if (running) { return; }
      running = true;
      last = 0;
      window.requestAnimationFrame(tick);
    }

    var heroVisible = true;
    if ('IntersectionObserver' in window) {
      new IntersectionObserver(function (entries) {
        heroVisible = entries[0].isIntersecting;
        if (heroVisible) { start(); }
      }).observe(hero);
    }

    var tiltX = 0;
    var tiltY = 0;
    function tick(now) {
      if (!heroVisible) { running = false; return; }
      var dt = last ? Math.min((now - last) / 1000, 1 / 30) : 1 / 60;
      last = now;

      var p = clamp01(window.pageYOffset / heroH);

      var px = mark.x.x;
      var py = mark.y.x;
      step(mark.x, dt);
      step(mark.y, dt);
      // Tilt follows velocity, eased so it never snaps.
      var vx = (mark.x.x - px) / dt;
      var vy = (mark.y.x - py) / dt;
      tiltY += (Math.max(-22, Math.min(22, vx * .02)) - tiltY) * .08;
      tiltX += (Math.max(-22, Math.min(22, -vy * .02)) - tiltX) * .08;

      heroMark.style.transform =
        'translate3d(' + mark.x.x.toFixed(1) + 'px,' + mark.y.x.toFixed(1) + 'px,0) ' +
        'rotateY(' + tiltY.toFixed(2) + 'deg) rotateX(' + tiltX.toFixed(2) + 'deg) ' +
        'scale(' + Math.max(0, 1 - p * 2).toFixed(3) + ')';

      window.requestAnimationFrame(tick);
    }
    start();
  }

  /* Warp: the home never scrolls. A downward gesture (wheel, swipe, key)
     rolls clouds in over a night sky — the exact opening frame of the Parc
     infantil page — and once they cover the screen, that page loads, so the
     hand-over is seamless. DESCOBREIX opens the menu instead (cd-nav.js).
     Reset when the page is shown again (back button). */
  var warpUrl = hero && hero.getAttribute('data-cd-warp');
  if (warpUrl) {
    var warping = false;
    root.classList.add('cd-home-lock');

    // Same cloud layout as the park intro (page-7.tpl), so the frames match.
    var CLOUDS = [
      [-8, 8, 1.5, -1], [58, 2, 1.6, 1], [-14, 40, 1.9, -1], [52, 36, 2, 1],
      [18, 22, 1.4, -1], [36, 52, 1.7, 1], [-6, 70, 2.1, -1], [48, 72, 2.2, 1],
      [24, 84, 2, -1]
    ];
    var veil = document.createElement('div');
    veil.className = 'cd-warp';
    veil.setAttribute('aria-hidden', 'true');
    var html = '';
    for (var c = 0; c < CLOUDS.length; c++) {
      html += '<i class="cd-warp__cloud" style="--x:' + CLOUDS[c][0] + '%;--y:' + CLOUDS[c][1] +
        '%;--s:' + CLOUDS[c][2] + ';--side:' + CLOUDS[c][3] + ';--k:' + c + '"></i>';
    }
    veil.innerHTML = html;
    document.body.appendChild(veil);

    var warp = function () {
      if (warping || document.body.classList.contains('cd-nav-open')) { return; }
      warping = true;
      // Start the guided tour: each page hands over to the next on scroll
      // (cd-nav.js). Following any link ends it.
      try { window.sessionStorage.setItem('cd-tour', '1'); } catch (err) {}
      if (prefersReducedMotion) { window.location.href = warpUrl; return; }
      root.classList.add('cd-warping');
      window.setTimeout(function () { window.location.href = warpUrl; }, 1100);
    };

    window.addEventListener('wheel', function (e) {
      if (document.body.classList.contains('cd-nav-open')) { return; }
      e.preventDefault();
      if (e.deltaY > 8) { warp(); }
    }, { passive: false });

    var touchY = null;
    window.addEventListener('touchstart', function (e) { touchY = e.touches[0].clientY; }, { passive: true });
    window.addEventListener('touchmove', function (e) {
      if (touchY !== null && touchY - e.touches[0].clientY > 40) { touchY = null; warp(); }
    }, { passive: true });

    window.addEventListener('keydown', function (e) {
      if (document.body.classList.contains('cd-nav-open')) { return; }
      if (['ArrowDown', 'PageDown', ' ', 'Spacebar', 'End'].indexOf(e.key) !== -1 &&
          !(e.target && e.target.closest && e.target.closest('button, a, input, select, textarea'))) {
        e.preventDefault();
        warp();
      }
    });

    window.addEventListener('pageshow', function () {
      warping = false;
      root.classList.remove('cd-warping');
      window.scrollTo(0, 0);
    });
  }

  /* ------------------------------------------------------------------------
     3. Mobile sticky booking CTA — appears once the hero is behind you.
     ------------------------------------------------------------------------ */

  var stickyCta = document.querySelector('[data-cd-sticky-cta]');

  if (stickyCta && hero && 'IntersectionObserver' in window) {
    document.body.classList.add('cd-has-sticky-cta');
    new IntersectionObserver(function (entries) {
      stickyCta.classList.toggle('is-visible', !entries[0].isIntersecting);
    }, { threshold: 0, rootMargin: '-60% 0px 0px 0px' }).observe(hero);
  } else if (stickyCta) {
    document.body.classList.add('cd-has-sticky-cta');
    stickyCta.classList.add('is-visible');
  }

  /* ------------------------------------------------------------------------
     4. Scroll-driven properties
        One rAF loop, one passive scroll listener. Geometry is measured on
        resize only, never per frame.
     ------------------------------------------------------------------------ */

  var tracked = [];
  var ticking = false;
  var viewportH = window.innerHeight;

  var introRail = home.querySelector('[data-cd-words]');
  var introWords = introRail ? introRail.querySelectorAll('.cd-w') : [];
  var galleryRail = home.querySelector('[data-cd-gallery]');
  var galleryTrack = galleryRail ? galleryRail.querySelector('.cd-gallery__track') : null;
  var galleryViewport = galleryRail ? galleryRail.querySelector('.cd-gallery__viewport') : null;
  var galleryMaxShift = 0;

  function collect() {
    tracked.length = 0;

    var progressEls = home.querySelectorAll('[data-cd-progress]');
    for (var i = 0; i < progressEls.length; i++) {
      tracked.push({ el: progressEls[i], kind: 'progress', strength: 0 });
    }

    var parallaxEls = home.querySelectorAll('[data-cd-parallax]');
    for (var j = 0; j < parallaxEls.length; j++) {
      tracked.push({
        el: parallaxEls[j],
        kind: 'parallax',
        strength: parseFloat(parallaxEls[j].getAttribute('data-cd-parallax')) || 0
      });
    }

    if (introRail) { tracked.push({ el: introRail, kind: 'words', strength: 0 }); }
    if (galleryRail) { tracked.push({ el: galleryRail, kind: 'gallery', strength: 0 }); }

    measure();
  }

  var siteHeader = document.getElementById('header');

  function measureHeader() {
    // The hero subtracts this so its scroll cue lands just above the fold.
    root.style.setProperty('--cd-header-h', (siteHeader ? siteHeader.offsetHeight : 0) + 'px');
  }

  function measure() {
    viewportH = window.innerHeight;
    var scrollY = window.pageYOffset;

    measureHeader();

    for (var i = 0; i < tracked.length; i++) {
      var box = tracked[i].el.getBoundingClientRect();
      tracked[i].top = box.top + scrollY;
      tracked[i].height = box.height;
    }

    // The gallery only pins on a wide screen with motion allowed; otherwise it
    // stays a natively swipeable strip.
    if (galleryRail && galleryTrack && galleryViewport) {
      var shouldPin = desktopQuery.matches && !prefersReducedMotion;

      galleryRail.classList.toggle('is-pinned', shouldPin);
      galleryViewport.classList.toggle('is-pinned-viewport', shouldPin);

      if (shouldPin) {
        galleryMaxShift = Math.max(0, galleryTrack.scrollWidth - galleryViewport.clientWidth);
        // Re-measure the rail: toggling .is-pinned changed its height.
        var railBox = galleryRail.getBoundingClientRect();
        for (var g = 0; g < tracked.length; g++) {
          if (tracked[g].kind === 'gallery') {
            tracked[g].top = railBox.top + window.pageYOffset;
            tracked[g].height = railBox.height;
          }
        }
      } else {
        galleryMaxShift = 0;
        galleryRail.style.removeProperty('--cd-shift');
      }
    }
  }

  function clamp01(v) { return v < 0 ? 0 : (v > 1 ? 1 : v); }

  function update() {
    ticking = false;
    var scrollY = window.pageYOffset;

    for (var i = 0; i < tracked.length; i++) {
      var t = tracked[i];

      // Skip anything comfortably off screen.
      if (t.top > scrollY + viewportH * 1.4 || t.top + t.height < scrollY - viewportH * 0.4) {
        continue;
      }

      if (t.kind === 'parallax') {
        // -1 → 1 as the element crosses the viewport.
        var centre = t.top + t.height / 2 - (scrollY + viewportH / 2);
        var norm = centre / (viewportH / 2 + t.height / 2);
        t.el.style.setProperty('--cd-y', (norm * t.strength).toFixed(2) + 'px');
        continue;
      }

      // Progress of the element through the viewport, 0 → 1.
      var travel = t.height + viewportH;
      var p = clamp01((scrollY + viewportH - t.top) / travel);

      if (t.kind === 'progress') {
        t.el.style.setProperty('--cd-p', p.toFixed(4));
      } else if (t.kind === 'words') {
        // The sticky statement uses its own, tighter window so the words are
        // fully lit well before the section leaves.
        var wp = clamp01((scrollY - t.top) / Math.max(1, t.height - viewportH));
        var lit = Math.round(wp * 1.35 * introWords.length);
        for (var w = 0; w < introWords.length; w++) {
          introWords[w].classList.toggle('is-lit', w < lit);
        }
      } else if (t.kind === 'gallery') {
        // Self-heal: if the track was measured before its images had settled,
        // the shift would be stuck at 0 until the next resize.
        if (galleryMaxShift === 0 && galleryTrack && galleryViewport &&
            galleryRail.classList.contains('is-pinned')) {
          galleryMaxShift = Math.max(0, galleryTrack.scrollWidth - galleryViewport.clientWidth);
        }
        if (galleryMaxShift === 0) { continue; }

        var gp = clamp01((scrollY - t.top) / Math.max(1, t.height - viewportH));
        t.el.style.setProperty('--cd-shift', (gp * galleryMaxShift).toFixed(1) + 'px');
      }
    }
  }

  function onScroll() {
    if (!ticking) {
      ticking = true;
      window.requestAnimationFrame(update);
    }
  }

  var resizeTimer = null;
  function onResize() {
    window.clearTimeout(resizeTimer);
    resizeTimer = window.setTimeout(function () {
      measure();
      update();
    }, 150);
  }

  function enableScrollEffects() {
    collect();
    update();
    window.addEventListener('scroll', onScroll, { passive: true });
    window.addEventListener('resize', onResize, { passive: true });
    if (desktopQuery.addEventListener) {
      desktopQuery.addEventListener('change', onResize);
    }
  }

  function disableScrollEffects() {
    window.removeEventListener('scroll', onScroll);
    window.removeEventListener('resize', onResize);
    tracked.length = 0;
    if (galleryRail) {
      galleryRail.classList.remove('is-pinned');
      galleryRail.style.removeProperty('--cd-shift');
    }
    if (galleryViewport) { galleryViewport.classList.remove('is-pinned-viewport'); }
    for (var w = 0; w < introWords.length; w++) { introWords[w].classList.add('is-lit'); }
  }

  if (introRail) { introRail.classList.add('cd-js-on'); }

  measureHeader();
  window.addEventListener('resize', measureHeader, { passive: true });

  if (prefersReducedMotion) {
    disableScrollEffects();
  } else {
    enableScrollEffects();
  }

  // Honour the preference being flipped mid-session.
  if (reduceMotionQuery.addEventListener) {
    reduceMotionQuery.addEventListener('change', function (e) {
      prefersReducedMotion = e.matches;
      if (prefersReducedMotion) {
        disableScrollEffects();
      } else {
        enableScrollEffects();
      }
    });
  }

  // Late-loading images change section heights; re-measure once they settle.
  window.addEventListener('load', function () {
    measure();
    update();
  }, { once: true });

  root.classList.add('cd-ready');
})();
