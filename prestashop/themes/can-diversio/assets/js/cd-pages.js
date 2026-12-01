/* ==========================================================================
   Can Diversió — inner pages (Qui som, Planeta Màgic, Contacte)

   Small sibling of cd-home.js, scoped to .cd-page so the two never both act on
   the same element. Reveals only: no pinning, no parallax, no scroll hijack.
   ========================================================================== */

(function () {
  'use strict';

  var page = document.querySelector('.cd-page');
  if (!page) { return; }

  /* --- reveal on scroll --------------------------------------------------- */

  var targets = page.querySelectorAll('[data-cd-reveal]');

  if ('IntersectionObserver' in window) {
    var observer = new IntersectionObserver(function (entries) {
      for (var i = 0; i < entries.length; i++) {
        if (entries[i].isIntersecting) {
          entries[i].target.classList.add('is-in');
          observer.unobserve(entries[i].target);
        }
      }
    }, { rootMargin: '0px 0px -10% 0px', threshold: 0.12 });

    for (var t = 0; t < targets.length; t++) { observer.observe(targets[t]); }
  } else {
    for (var f = 0; f < targets.length; f++) { targets[f].classList.add('is-in'); }
  }

  /* --- vertical video card ------------------------------------------------
     Same policy as the home hero: nothing downloads on a metered or slow
     connection, or when reduced motion is requested. The poster carries the
     card on its own in those cases.
     ---------------------------------------------------------------------- */

  var video = page.querySelector('[data-cd-video]');
  if (!video) { return; }

  function connectionAllowsVideo() {
    var c = navigator.connection || navigator.mozConnection || navigator.webkitConnection;
    if (!c) { return true; }
    if (c.saveData) { return false; }
    return !/(^|\b)(slow-2g|2g|3g)$/.test(c.effectiveType || '');
  }

  if (window.matchMedia('(prefers-reduced-motion: reduce)').matches || !connectionAllowsVideo()) {
    return;
  }

  function attachSources() {
    var sources = video.querySelectorAll('source[data-src]');
    if (!sources.length) { return; }
    for (var i = 0; i < sources.length; i++) {
      sources[i].setAttribute('src', sources[i].getAttribute('data-src'));
      sources[i].removeAttribute('data-src');
    }
    video.setAttribute('preload', 'auto');
    video.load();
  }

  function safePlay() {
    var p = video.play();
    if (p && typeof p.catch === 'function') { p.catch(function () {}); }
  }

  if ('IntersectionObserver' in window) {
    // Only fetch the file once the card is actually approaching the viewport.
    new IntersectionObserver(function (entries) {
      for (var i = 0; i < entries.length; i++) {
        if (entries[i].isIntersecting) {
          attachSources();
          safePlay();
        } else if (!video.paused) {
          video.pause();
        }
      }
    }, { threshold: 0.15, rootMargin: '200px 0px' }).observe(video);
  } else {
    attachSources();
    safePlay();
  }
})();

/* --------------------------------------------------------------------------
   Contact form prefill — the Parc infantil booking builder (cd-parc.js)
   sends `?missatge=…`; drop it into the contact form's message box so the
   visitor only has to add an e-mail and send.
   -------------------------------------------------------------------------- */
(function () {
  'use strict';
  var params;
  try { params = new URLSearchParams(window.location.search); } catch (e) { return; }
  var text = params.get('missatge');
  if (!text) { return; }
  var box = document.querySelector('textarea[name="message"]');
  if (box && !box.value) { box.value = text; }
})();

/* --------------------------------------------------------------------------
   Contacte — #XARXES SOCIALS: background lines rise in one after another as
   they enter, and the section warms up as you scroll through it.
   -------------------------------------------------------------------------- */
(function () {
  'use strict';
  var sec = document.querySelector('[data-cs]');
  if (!sec) { return; }

  var rows = Array.prototype.slice.call(sec.querySelectorAll('.cs-title, .cs-line'));
  if (!('IntersectionObserver' in window) ||
      window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
    rows.forEach(function (r) { r.classList.add('is-in'); });
    return;
  }

  // Rows entering together are staggered by 0.1 s.
  var obs = new IntersectionObserver(function (entries) {
    var k = 0;
    entries.forEach(function (entry) {
      if (entry.isIntersecting) {
        entry.target.style.setProperty('--k', String(k++));
        entry.target.classList.add('is-in');
        obs.unobserve(entry.target);
      }
    });
  }, { rootMargin: '0px 0px -5% 0px' });
  rows.forEach(function (r) { obs.observe(r); });

  var ticking = false;
  function warm() {
    ticking = false;
    var r = sec.getBoundingClientRect();
    var vh = window.innerHeight;
    var p = Math.max(0, Math.min(1, (vh - r.top) / (r.height + vh)));
    sec.style.setProperty('--sp', p.toFixed(3));
  }
  window.addEventListener('scroll', function () {
    if (!ticking) { ticking = true; window.requestAnimationFrame(warm); }
  }, { passive: true });
  warm();
})();
