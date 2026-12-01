/* ==========================================================================
   Can Diversió — PREUS behaviour (cms page 8)
   Markup: templates/cms/page-8.tpl · Styles: assets/css/cd-preus.css

     • Mode switch (Per hores · Matí · Tot el dia) re-prices the rate cards,
       with a sliding glider and rolling numbers.
     • Calculator: activity + hours + people → total, with a hint when the
       morning or full-day ticket works out cheaper.
     • Combos tilt toward the pointer; picking one (or the calculator result)
       fills the sticky booking bar, which links to a prefilled contact form.

   PROTOTYPE PRICES: keep PRICES in sync with the data-* attributes in the
   template until the real tariff arrives.
   ========================================================================== */

(function () {
  'use strict';

  var page = document.querySelector('[data-pr]');
  if (!page) { return; }

  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  var PRICES = {
    parc:   { hora: 8,  mati: 15, dia: 20, unit: ['Nens', 'nen', 'nens'],             name: 'Parc infantil' },
    bolera: { hora: 24, mati: 60, dia: 99, unit: ['Pistes', 'pista', 'pistes'],       name: 'Bolera' },
    arcade: { hora: 10, mati: 18, dia: 25, unit: ['Targetes', 'targeta', 'targetes'], name: 'Arcade' }
  };
  var MATI_HOURS = 4;   // 10 h – 14 h

  /* ---- Smooth scroll + reveals -------------------------------------------- */

  var lenis = null;
  if (!reduceMotion && typeof window.Lenis === 'function') {
    lenis = new window.Lenis({ duration: 1.15, smoothWheel: true, wheelMultiplier: .9 });
    var raf = function (t) { lenis.raf(t); window.requestAnimationFrame(raf); };
    window.requestAnimationFrame(raf);
  }
  function goTo(el) {
    if (lenis) { lenis.scrollTo(el, { offset: -90, duration: 1.2 }); }
    else { el.scrollIntoView({ behavior: reduceMotion ? 'auto' : 'smooth' }); }
  }

  var reveals = page.querySelectorAll('[data-cd-reveal]');
  if ('IntersectionObserver' in window && !reduceMotion) {
    var ro = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) { e.target.classList.add('is-in'); ro.unobserve(e.target); }
      });
    }, { rootMargin: '0px 0px -8% 0px', threshold: .1 });
    reveals.forEach(function (el) { ro.observe(el); });
  } else {
    reveals.forEach(function (el) { el.classList.add('is-in'); });
  }

  function roll(el, value) {
    el.textContent = String(value);
    if (reduceMotion) { return; }
    el.classList.remove('pr-roll');
    void el.offsetWidth;
    el.classList.add('pr-roll');
  }

  /* ---- Mode switch ----------------------------------------------------------- */

  var sw = page.querySelector('[data-pr-switch]');
  var modeBtns = Array.prototype.slice.call(sw.querySelectorAll('[data-pr-mode]'));
  var rates = Array.prototype.slice.call(page.querySelectorAll('.pr-rate'));
  var note = page.querySelector('[data-pr-mode-note]');
  var NOTES = { hora: 'Preu per hora', mati: 'Preu del matí · 10 h a 14 h', dia: 'Preu de tot el dia' };

  function placeGlider(btn) {
    sw.style.setProperty('--gx', btn.offsetLeft + 'px');
    sw.style.setProperty('--gw', btn.offsetWidth + 'px');
  }

  function setMode(mode) {
    modeBtns.forEach(function (b) {
      var on = b.getAttribute('data-pr-mode') === mode;
      b.setAttribute('aria-checked', on ? 'true' : 'false');
      if (on) { placeGlider(b); }
    });
    rates.forEach(function (card) {
      roll(card.querySelector('[data-pr-amount]'), card.getAttribute('data-' + mode));
      card.querySelector('[data-pr-unit]').textContent = card.getAttribute('data-unit-' + mode);
    });
    note.textContent = NOTES[mode];
  }

  modeBtns.forEach(function (b) {
    b.addEventListener('click', function () { setMode(b.getAttribute('data-pr-mode')); });
  });
  sw.addEventListener('keydown', function (e) {
    if (e.key !== 'ArrowRight' && e.key !== 'ArrowLeft') { return; }
    var i = modeBtns.indexOf(document.activeElement);
    if (i < 0) { return; }
    var next = modeBtns[(i + (e.key === 'ArrowRight' ? 1 : modeBtns.length - 1)) % modeBtns.length];
    next.focus();
    next.click();
  });
  window.addEventListener('resize', function () {
    placeGlider(sw.querySelector('[aria-checked="true"]'));
  }, { passive: true });
  if (document.fonts && document.fonts.ready) {
    document.fonts.ready.then(function () { placeGlider(sw.querySelector('[aria-checked="true"]')); });
  }
  placeGlider(modeBtns[0]);

  /* ---- Booking bar ------------------------------------------------------------ */

  var bar = page.querySelector('[data-pr-bar]');
  var barText = bar.querySelector('[data-pr-bar-text]');
  var barTotal = bar.querySelector('[data-pr-bar-total]');
  var book = bar.querySelector('[data-pr-book]');
  var contactUrl = page.getAttribute('data-pr-contact');
  var selection = null;

  function select(sel) {
    selection = sel;
    barText.textContent = sel.label;
    barTotal.textContent = sel.total + ' €';
    var msg = 'Hola! Voldria reservar: ' + sel.label + ' (total estimat ' + sel.total + ' €).';
    book.href = contactUrl + (contactUrl.indexOf('?') === -1 ? '?' : '&') +
      (sel.activity ? 'activitat=' + encodeURIComponent(sel.activity) + '&' : '') +
      'missatge=' + encodeURIComponent(msg);
    bar.classList.add('is-on');
    if (!reduceMotion) {
      bar.classList.remove('is-bump');
      void bar.offsetWidth;
      bar.classList.add('is-bump');
    }
  }

  // The bar also slides in once the hero is behind you.
  var hero = page.querySelector('.pr-hero');
  if (hero && 'IntersectionObserver' in window) {
    new IntersectionObserver(function (entries) {
      if (!selection) { bar.classList.toggle('is-on', !entries[0].isIntersecting); }
    }).observe(hero);
  }

  /* ---- Calculator ------------------------------------------------------------- */

  var actInputs = Array.prototype.slice.call(page.querySelectorAll('input[name="pr-act"]'));
  var hoursIn = page.querySelector('[data-pr-hours]');
  var hoursOut = page.querySelector('[data-pr-hours-out]');
  var peopleOut = page.querySelector('[data-pr-people]');
  var peopleLabel = page.querySelector('[data-pr-people-label]');
  var totalOut = page.querySelector('[data-pr-total]');
  var breakdown = page.querySelector('[data-pr-breakdown]');
  var hint = page.querySelector('[data-pr-hint]');
  var people = 2;
  var lastTotal = null;

  function activity() {
    var on = actInputs.filter(function (i) { return i.checked; })[0];
    return on ? on.value : 'parc';
  }

  function calc() {
    var key = activity();
    var p = PRICES[key];
    var h = parseInt(hoursIn.value, 10);
    var total = p.hora * h * people;
    var u = people === 1 ? p.unit[1] : p.unit[2];

    hoursOut.textContent = h + ' h';
    hoursIn.style.setProperty('--fill', ((h - 1) / 7 * 100) + '%');
    peopleLabel.textContent = p.unit[0];
    peopleOut.textContent = String(people);
    if (total !== lastTotal) { roll(totalOut, total); lastTotal = total; }
    breakdown.textContent = p.hora + ' € × ' + h + ' h × ' + people + ' ' + u;

    // Cheaper ticket?
    var tip = '';
    if (h <= MATI_HOURS && p.mati * people < total) {
      tip = 'Amb la tarifa Matí et surt per ' + (p.mati * people) + ' € (estalvies ' + (total - p.mati * people) + ' €).';
    } else if (p.dia * people < total) {
      tip = 'Amb la tarifa Tot el dia et surt per ' + (p.dia * people) + ' € (estalvies ' + (total - p.dia * people) + ' €).';
    }
    hint.hidden = !tip;
    hint.textContent = tip;
    return { key: key, p: p, h: h, total: total, u: u };
  }

  actInputs.forEach(function (i) { i.addEventListener('change', calc); });
  hoursIn.addEventListener('input', calc);
  page.querySelectorAll('[data-pr-people-step]').forEach(function (b) {
    b.addEventListener('click', function () {
      people = Math.max(1, Math.min(30, people + parseInt(b.getAttribute('data-pr-people-step'), 10)));
      calc();
    });
  });

  page.querySelector('[data-pr-add-calc]').addEventListener('click', function () {
    var r = calc();
    page.querySelectorAll('.pr-combo.is-picked').forEach(function (c) { c.classList.remove('is-picked'); });
    select({
      label: r.p.name + ' · ' + r.h + ' h · ' + people + ' ' + r.u,
      total: r.total,
      activity: r.key === 'arcade' ? 'arcade' : r.key
    });
  });

  // "Calcula ↓" on a rate card picks that activity and flies to the calculator.
  page.querySelectorAll('[data-pr-pick]').forEach(function (b) {
    b.addEventListener('click', function () {
      var key = b.getAttribute('data-pr-pick');
      actInputs.forEach(function (i) { i.checked = i.value === key; });
      calc();
      goTo(page.querySelector('#pr-calc'));
    });
  });

  calc();

  /* ---- Combos: tilt + pick ---------------------------------------------------- */

  var combos = Array.prototype.slice.call(page.querySelectorAll('.pr-combo'));
  if (!reduceMotion && window.matchMedia('(pointer: fine)').matches) {
    combos.forEach(function (card) {
      card.addEventListener('pointermove', function (e) {
        var r = card.getBoundingClientRect();
        var x = (e.clientX - r.left) / r.width - .5;
        var y = (e.clientY - r.top) / r.height - .5;
        card.style.setProperty('--ry', (x * 10).toFixed(2) + 'deg');
        card.style.setProperty('--rx', (-y * 10).toFixed(2) + 'deg');
      });
      card.addEventListener('pointerleave', function () {
        card.style.setProperty('--ry', '0deg');
        card.style.setProperty('--rx', '0deg');
      });
    });
  }

  combos.forEach(function (card) {
    card.querySelector('[data-pr-combo]').addEventListener('click', function () {
      combos.forEach(function (c) { c.classList.toggle('is-picked', c === card); });
      select({
        label: 'Combo ' + card.getAttribute('data-combo'),
        total: parseInt(card.getAttribute('data-price'), 10),
        activity: ''
      });
    });
  });
}());
