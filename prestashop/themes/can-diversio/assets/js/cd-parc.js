/* ==========================================================================
   Can Diversió — PARC INFANTIL behaviour (cms page 7)
   Markup: templates/cms/page-7.tpl · Styles: assets/css/cd-parc.css

     0. Smooth     Lenis inertia scrolling (vendor/lenis, MIT)
     1. Intro      writes --p (0 → 1) so the clouds part; twinkling stars
     1b. Escena    layer parallax (pointer + dolly) and the rising-cloud exit
     2. Packs      on touch screens, pops a pack's props when it is centred
     3. Opinions   scroll drives the deck: cards swipe right / left in turn
     4. Lightbox   the "+" hotspots open photos of the park
     5. Reserva    live booking ticket → prefilled contact form

   Dependency free. One scroll listener, rAF-throttled; transforms only.
   ========================================================================== */

(function () {
  'use strict';

  var page = document.querySelector('.cd-parc');
  if (!page) { return; }

  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  function clamp01(v) { return v < 0 ? 0 : (v > 1 ? 1 : v); }
  function pageTop(el) { return el.getBoundingClientRect().top + window.pageYOffset; }

  /* ---- 0. Smooth scroll ---------------------------------------------------
     Lenis keeps native scroll positions, so position: sticky and every
     pageYOffset read below keep working; it only eases the wheel. */
  var lenis = null;
  if (!reduceMotion && typeof window.Lenis === 'function') {
    lenis = new window.Lenis({ duration: 1.15, smoothWheel: true, wheelMultiplier: .9 });
    var lenisRaf = function (time) {
      lenis.raf(time);
      window.requestAnimationFrame(lenisRaf);
    };
    window.requestAnimationFrame(lenisRaf);
  }

  function smoothTo(el) {
    if (lenis) { lenis.scrollTo(el, { offset: 0, duration: 1.4 }); return; }
    el.scrollIntoView({ behavior: reduceMotion ? 'auto' : 'smooth' });
  }

  /* ---- Reveals --------------------------------------------------------------
     cd-pages.js only handles .cd-page; this page is .cd-parc, so it reveals
     its own [data-cd-reveal] elements (rise + un-blur, see cd-parc.css). */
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

  /* ---- 1b. Escena: layered parallax + exit -------------------------------- */

  var scene = page.querySelector('[data-pk-scene]');
  var stage = scene && scene.querySelector('.pk-scene__stick');
  var sceneTop = 0;
  var sceneLen = 1;
  var sceneExit = 0;
  var pmx = 0;
  var pmy = 0;
  var tmx = 0;
  var tmy = 0;

  function measureScene() {
    if (!scene) { return; }
    sceneTop = pageTop(scene);
    sceneLen = Math.max(1, scene.offsetHeight - window.innerHeight);
  }

  if (stage && !reduceMotion && window.matchMedia('(pointer: fine)').matches) {
    window.addEventListener('pointermove', function (e) {
      tmx = (e.clientX / window.innerWidth) * 2 - 1;
      tmy = (e.clientY / window.innerHeight) * 2 - 1;
    }, { passive: true });
  }

  var sceneVisible = false;
  var sceneRunning = false;
  function sceneLoop() {
    if (!sceneVisible) { sceneRunning = false; return; }
    pmx += (tmx - pmx) * 0.06;
    pmy += (tmy - pmy) * 0.06;
    stage.style.setProperty('--mx', pmx.toFixed(4));
    stage.style.setProperty('--my', pmy.toFixed(4));
    window.requestAnimationFrame(sceneLoop);
  }
  if (stage && 'IntersectionObserver' in window && !reduceMotion) {
    new IntersectionObserver(function (entries) {
      sceneVisible = entries[0].isIntersecting;
      if (sceneVisible && !sceneRunning) {
        sceneRunning = true;
        window.requestAnimationFrame(sceneLoop);
      }
    }).observe(scene);
  }

  function updateScene(y) {
    if (!stage || reduceMotion) { return; }
    var q = clamp01((y - sceneTop) / sceneLen);
    // First half: a gentle dolly into the planet. Second: the clouds rise.
    sceneExit = clamp01((q - 0.5) / 0.5);
    var ease = sceneExit * sceneExit * (3 - 2 * sceneExit);
    stage.style.setProperty('--q', Math.min(1, q * 1.6).toFixed(4));
    stage.style.setProperty('--e', ease.toFixed(4));
  }

  /* ---- 1. Intro: clouds + stars ----------------------------------------- */

  var intro = page.querySelector('[data-pk-intro]');
  var introTop = 0;
  var introLen = 1;

  function measureIntro() {
    if (!intro) { return; }
    introTop = pageTop(intro);
    introLen = Math.max(1, intro.offsetHeight - window.innerHeight * 0.9);
  }

  var stars = [];
  var canvas = intro && intro.querySelector('[data-pk-stars]');
  var ctx = canvas && canvas.getContext ? canvas.getContext('2d') : null;
  var cw = 0;
  var ch = 0;

  function makeStars() {
    if (!ctx) { return; }
    var dpr = Math.min(window.devicePixelRatio || 1, 2);
    cw = canvas.clientWidth;
    ch = canvas.clientHeight;
    canvas.width = Math.round(cw * dpr);
    canvas.height = Math.round(ch * dpr);
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    stars = [];
    var n = Math.round((cw * ch) / 2200);
    for (var i = 0; i < n; i++) {
      stars.push({
        x: Math.random() * cw,
        y: Math.random() * ch * 0.85,
        r: 0.4 + Math.random() * 1.6,
        ph: Math.random() * 6.28,
        sp: 0.6 + Math.random() * 1.8
      });
    }
  }

  function drawStars(t) {
    if (!ctx) { return; }
    ctx.clearRect(0, 0, cw, ch);
    ctx.fillStyle = '#fff';
    for (var i = 0; i < stars.length; i++) {
      var s = stars[i];
      ctx.globalAlpha = reduceMotion ? 0.8 : 0.35 + 0.65 * (0.5 + 0.5 * Math.sin(s.ph + t * s.sp));
      ctx.beginPath();
      ctx.arc(s.x, s.y, s.r, 0, 6.2832);
      ctx.fill();
    }
    ctx.globalAlpha = 1;
  }

  var introVisible = true;
  var starsRunning = false;
  function starLoop(now) {
    if (!introVisible) { starsRunning = false; return; }
    drawStars(now / 1000);
    window.requestAnimationFrame(starLoop);
  }
  function startStars() {
    if (starsRunning || reduceMotion) { return; }
    starsRunning = true;
    window.requestAnimationFrame(starLoop);
  }

  if (intro && 'IntersectionObserver' in window) {
    new IntersectionObserver(function (entries) {
      introVisible = entries[0].isIntersecting;
      if (introVisible) { startStars(); }
    }).observe(intro);
  }

  /* ---- 2. Packs on touch screens ----------------------------------------- */

  if (window.matchMedia('(hover: none)').matches && 'IntersectionObserver' in window) {
    var packObserver = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        entry.target.classList.toggle('is-pop', entry.isIntersecting);
      });
    }, { rootMargin: '-35% 0px -35% 0px' });
    page.querySelectorAll('.pk-pack').forEach(function (el) { packObserver.observe(el); });
  }

  /* ---- 2b. Prices track: arrows + side slide-in ------------------------- */

  var track = page.querySelector('[data-pk-track]');
  if (track) {
    var priceCards = track.querySelectorAll('.pk-price');
    priceCards.forEach(function (c, i) { c.style.setProperty('--k', String(i)); });

    var arrows = page.querySelectorAll('[data-pk-slide]');
    var syncArrows = function () {
      var max = track.scrollWidth - track.clientWidth - 2;
      arrows.forEach(function (b) {
        var dir = parseInt(b.getAttribute('data-pk-slide'), 10);
        b.disabled = dir < 0 ? track.scrollLeft <= 2 : track.scrollLeft >= max;
      });
    };
    arrows.forEach(function (b) {
      b.addEventListener('click', function () {
        var step = priceCards[0] ? priceCards[0].offsetWidth + 20 : 300;
        track.scrollBy({
          left: parseInt(b.getAttribute('data-pk-slide'), 10) * step,
          behavior: reduceMotion ? 'auto' : 'smooth'
        });
      });
    });
    track.addEventListener('scroll', syncArrows, { passive: true });
    window.addEventListener('resize', syncArrows, { passive: true });
    syncArrows();

    if ('IntersectionObserver' in window && !reduceMotion) {
      new IntersectionObserver(function (entries, obs) {
        if (entries[0].isIntersecting) {
          track.classList.add('is-in');
          obs.disconnect();
        }
      }, { threshold: 0.25 }).observe(track);
    } else {
      track.classList.add('is-in');
    }
  }

  /* ---- 3. Opinions deck --------------------------------------------------- */

  var reviews = page.querySelector('[data-pk-reviews]');
  var cards = reviews ? Array.prototype.slice.call(reviews.querySelectorAll('.pk-card')) : [];
  var reviewsTop = 0;
  var reviewsLen = 1;

  function measureReviews() {
    if (!reviews) { return; }
    reviewsTop = pageTop(reviews);
    reviewsLen = Math.max(1, reviews.offsetHeight - window.innerHeight);
  }

  cards.forEach(function (card, i) {
    card.style.zIndex = String(cards.length - i);
    // Right = "like" for even cards, left for odd: it reads as a real swipe.
    if (i % 2) { card.classList.add('is-left'); }
  });

  function updateDeck(scrollY) {
    if (!cards.length || reduceMotion) { return; }
    // A short lead-in and tail so the first and last cards get a moment.
    var p = clamp01((scrollY - reviewsTop) / reviewsLen);
    var span = 0.82 / cards.length;
    var progress = (p - 0.08) / span;          // 0..n
    for (var i = 0; i < cards.length; i++) {
      var card = cards[i];
      var t = clamp01(progress - i);            // this card's swipe, 0 → 1
      var dir = i % 2 ? -1 : 1;
      if (t > 0) {
        var ease = t * t * (3 - 2 * t);
        card.style.transform =
          'translate3d(' + (dir * ease * 135).toFixed(1) + '%,' + (-ease * 8).toFixed(1) + '%,0) ' +
          'rotate(' + (dir * ease * 26).toFixed(2) + 'deg)';
        card.style.setProperty('--stamp', Math.min(1, t * 2.5).toFixed(2));
      } else {
        // Waiting in the stack: each card behind sits a little lower/smaller.
        var depth = Math.max(0, i - Math.max(0, progress));
        var k = Math.min(depth, 3);
        card.style.transform =
          'translate3d(0,' + (k * 14).toFixed(1) + 'px,0) scale(' + (1 - k * 0.05).toFixed(3) + ') ' +
          'rotate(' + ((i % 2 ? -1 : 1) * Math.min(k, 1) * 2).toFixed(2) + 'deg)';
        card.style.setProperty('--stamp', '0');
      }
    }
  }

  /* ---- Scroll loop --------------------------------------------------------- */

  var ticking = false;
  function onScroll() {
    if (ticking) { return; }
    ticking = true;
    window.requestAnimationFrame(function () {
      ticking = false;
      var y = window.pageYOffset;
      if (intro && !reduceMotion) {
        intro.style.setProperty('--p', clamp01((y - introTop) / introLen).toFixed(4));
      }
      updateScene(y);
      updateDeck(y);
    });
  }

  function measureAll() {
    measureIntro();
    measureScene();
    measureReviews();
    makeStars();
    drawStars(0);
    onScroll();
  }

  measureAll();
  window.addEventListener('scroll', onScroll, { passive: true });
  var resizeTimer = null;
  window.addEventListener('resize', function () {
    window.clearTimeout(resizeTimer);
    resizeTimer = window.setTimeout(measureAll, 150);
  }, { passive: true });
  window.addEventListener('load', measureAll);
  startStars();

  /* ---- 4. Lightbox --------------------------------------------------------- */

  var box = page.querySelector('[data-pk-lightbox]');
  if (box) {
    var photos = Array.prototype.map.call(
      box.querySelector('[data-pk-photos]').content.querySelectorAll('a'),
      function (a) { return { src: a.getAttribute('href'), cap: a.getAttribute('data-cap') }; }
    );
    var img = box.querySelector('[data-pk-img]');
    var cap = box.querySelector('[data-pk-cap]');
    var current = 0;
    var opener = null;

    var show = function (i) {
      current = (i + photos.length) % photos.length;
      img.src = photos[current].src;
      img.alt = photos[current].cap;
      cap.textContent = photos[current].cap;
    };

    var open = function (i, from) {
      opener = from;
      show(i);
      box.hidden = false;
      document.body.style.overflow = 'hidden';
      window.requestAnimationFrame(function () { box.classList.add('is-open'); });
      box.querySelector('[data-pk-close]').focus();
    };

    var close = function () {
      box.classList.remove('is-open');
      document.body.style.overflow = '';
      window.setTimeout(function () { box.hidden = true; }, 250);
      if (opener) { opener.focus(); }
    };

    page.querySelectorAll('[data-pk-open]').forEach(function (btn) {
      btn.addEventListener('click', function () {
        open(parseInt(btn.getAttribute('data-pk-open'), 10) || 0, btn);
      });
    });
    box.querySelector('[data-pk-close]').addEventListener('click', close);
    box.querySelector('[data-pk-prev]').addEventListener('click', function () { show(current - 1); });
    box.querySelector('[data-pk-next]').addEventListener('click', function () { show(current + 1); });
    box.addEventListener('click', function (e) { if (e.target === box) { close(); } });
    box.addEventListener('keydown', function (e) {
      if (e.key === 'Escape') { close(); }
      if (e.key === 'ArrowLeft') { show(current - 1); }
      if (e.key === 'ArrowRight') { show(current + 1); }
      if (e.key === 'Tab') {
        var f = box.querySelectorAll('button');
        if (e.shiftKey && document.activeElement === f[0]) { e.preventDefault(); f[f.length - 1].focus(); }
        else if (!e.shiftKey && document.activeElement === f[f.length - 1]) { e.preventDefault(); f[0].focus(); }
      }
    });
  }

  /* ---- 5. Reserva: live ticket ------------------------------------------- */

  var form = page.querySelector('[data-pk-builder]');
  if (!form) { return; }

  // PROTOTYPE prices (€ per child) — placeholders until the shop confirms.
  var PRICES = {
    parc: { '1h': 8, '2h': 12, 'mig-dia': 15, 'tot-el-dia': 20 },
    aniversari: 18,
    'aniversari-bolera': 24,
    'aniversari-bolera-dinar': 32,
    'aniversari-show': 26
  };
  var PLAN_LABEL = {
    parc: 'Parc infantil',
    aniversari: 'El teu aniversari',
    'aniversari-bolera': 'Aniversari + Bolera',
    'aniversari-bolera-dinar': 'Aniversari + Bolera + Dinar',
    'aniversari-show': 'Aniversari + Show'
  };
  var TIME_LABEL = { '1h': '1 hora', '2h': '2 hores', 'mig-dia': 'Mig dia', 'tot-el-dia': 'Tot el dia' };
  var SLOT_LABEL = { mati: 'Matí', migdia: 'Migdia', tarda: 'Tarda' };

  var kidsOut = form.querySelector('[data-pk-kids]');
  var kidsIn = form.querySelector('input[name="nens"]');
  var dateIn = form.querySelector('[data-pk-date]');
  var timeStep = form.querySelector('[data-pk-only="parc"]');
  var ticket = form.querySelector('.pk-ticket');
  var sum = {
    plan: form.querySelector('[data-pk-sum-plan]'),
    time: form.querySelector('[data-pk-sum-time]'),
    day: form.querySelector('[data-pk-sum-day]'),
    slot: form.querySelector('[data-pk-sum-slot]'),
    kids: form.querySelector('[data-pk-sum-kids]'),
    total: form.querySelector('[data-pk-sum-total]')
  };

  // No booking in the past.
  var today = new Date();
  today.setMinutes(today.getMinutes() - today.getTimezoneOffset());
  dateIn.min = today.toISOString().slice(0, 10);

  function val(name) {
    var el = form.querySelector('input[name="' + name + '"]:checked');
    return el ? el.value : '';
  }

  function prettyDate(iso) {
    if (!iso) { return 'Tria un dia'; }
    var d = new Date(iso + 'T12:00:00');
    try {
      return d.toLocaleDateString('ca-ES', { weekday: 'short', day: 'numeric', month: 'long' });
    } catch (e) {
      return iso;
    }
  }

  function update() {
    var plan = val('pla');
    var time = val('temps');
    var kids = parseInt(kidsIn.value, 10) || 1;
    var isParc = plan === 'parc';

    timeStep.hidden = !isParc;
    // Renumber the steps after the optional one.
    var n = isParc ? 3 : 2;
    form.querySelectorAll('[data-pk-n]').forEach(function (el) { el.textContent = String(n++); });

    var each = isParc ? PRICES.parc[time] : PRICES[plan];
    sum.plan.textContent = PLAN_LABEL[plan];
    sum.time.textContent = isParc ? TIME_LABEL[time] : 'Festa completa';
    sum.day.textContent = prettyDate(dateIn.value);
    sum.slot.textContent = SLOT_LABEL[val('franja')] || '—';
    sum.kids.textContent = String(kids);
    sum.total.textContent = (each * kids) + '€';
  }

  function setKids(n) {
    var k = Math.max(1, Math.min(40, n));
    kidsIn.value = String(k);
    kidsOut.textContent = String(k);
    kidsOut.classList.remove('is-bump');
    void kidsOut.offsetWidth;
    kidsOut.classList.add('is-bump');
    update();
  }

  form.querySelectorAll('[data-pk-step]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      setKids((parseInt(kidsIn.value, 10) || 1) + parseInt(btn.getAttribute('data-pk-step'), 10));
    });
  });
  form.addEventListener('change', update);
  form.addEventListener('input', update);

  // Pack and price buttons preselect the builder and fly down to it.
  page.querySelectorAll('[data-pk-pick]').forEach(function (el) {
    el.addEventListener('click', function (e) {
      var plan = el.getAttribute('data-pk-pick');
      var time = el.getAttribute('data-pk-time');
      var planIn = form.querySelector('input[name="pla"][value="' + plan + '"]');
      if (planIn) { planIn.checked = true; }
      if (time) {
        var timeIn = form.querySelector('input[name="temps"][value="' + time + '"]');
        if (timeIn) { timeIn.checked = true; }
      }
      update();
      e.preventDefault();
      smoothTo(document.getElementById('pk-reserva'));
    });
  });

  form.addEventListener('submit', function (e) {
    e.preventDefault();
    if (!dateIn.value) {
      dateIn.focus();
      dateIn.reportValidity && dateIn.reportValidity();
      return;
    }
    var plan = val('pla');
    var lines = [
      'Hola! Voldria reservar:',
      '• ' + sum.plan.textContent + (plan === 'parc' ? ' (' + sum.time.textContent + ')' : ''),
      '• Dia: ' + sum.day.textContent + ' · ' + sum.slot.textContent,
      '• Nens: ' + sum.kids.textContent,
      '• Total estimat: ' + sum.total.textContent
    ];
    var url = form.getAttribute('action');
    url += (url.indexOf('?') === -1 ? '?' : '&') +
      'activitat=' + encodeURIComponent(plan === 'parc' ? 'parc' : 'festa') +
      '&missatge=' + encodeURIComponent(lines.join('\n'));

    if (reduceMotion) { window.location.href = url; return; }
    ticket.classList.add('is-launch');
    window.setTimeout(function () { window.location.href = url; }, 750);
  });

  update();
}());
