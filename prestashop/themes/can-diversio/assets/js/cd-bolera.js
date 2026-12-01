/* ==========================================================================
   Can Diversió — BOLERA behaviour (cms page 9)
   Markup: templates/cms/page-9.tpl · Styles: assets/css/cd-bolera.css

     • Hero: a 320×180 pixel-art canvas, scaled up crisp — a ball rolls down
       the lane, hooks a little, and knocks the ten pins flying. "Strike!",
       reset, repeat. Paused while off screen; a still frame with reduced
       motion.
     • Titular: each giant word blurs/slides by its distance from the screen
       centre (--f), sharpening as it arrives.
     • Counters, nested gallery frames (--g), VIP booking → contact form.
   ========================================================================== */

(function () {
  'use strict';

  var page = document.querySelector('[data-bo]');
  if (!page) { return; }

  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  function clamp01(v) { return v < 0 ? 0 : (v > 1 ? 1 : v); }

  /* ---- Smooth scroll + reveals ------------------------------------------- */

  if (!reduceMotion && typeof window.Lenis === 'function') {
    var lenis = new window.Lenis({ duration: 1.15, smoothWheel: true, wheelMultiplier: .9 });
    var lraf = function (t) { lenis.raf(t); window.requestAnimationFrame(lraf); };
    window.requestAnimationFrame(lraf);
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

  /* ---- 1. Hero: pixel strike -------------------------------------------- */

  var canvas = page.querySelector('[data-bo-strike]');
  var strikeText = page.querySelector('[data-bo-strike-text]');
  if (canvas && canvas.getContext) {
    var ctx = canvas.getContext('2d');
    ctx.imageSmoothingEnabled = false;
    var W = 320, H = 180;
    var LOOP = 5.2;          // seconds per throw
    var HIT = 1.55;          // ball reaches the pins

    // Lane geometry (perspective trapezoid)
    var TOP_Y = 46, BOT_Y = 180;
    function laneX(y, side) {          // side −1 left edge, +1 right edge
      var t = (y - TOP_Y) / (BOT_Y - TOP_Y);
      var half = 18 + t * 62;
      return 160 + side * half;
    }
    function scaleAt(y) { return 0.35 + (y - TOP_Y) / (BOT_Y - TOP_Y) * 0.9; }

    // Ten pins: rows from the back (4) to the head pin (1)
    var PINS = [];
    [[4, 48], [3, 52], [2, 56], [1, 60]].forEach(function (row) {
      for (var i = 0; i < row[0]; i++) {
        PINS.push({ hx: 160 + (i - (row[0] - 1) / 2) * 7, hy: row[1] });
      }
    });

    function rect(x, y, w, h, c) { ctx.fillStyle = c; ctx.fillRect(Math.round(x), Math.round(y), Math.max(1, Math.round(w)), Math.max(1, Math.round(h))); }

    function drawAlley(t) {
      rect(0, 0, W, H, '#0E0A24');
      // neon strips on the back wall, pulsing
      var pulse = 0.6 + 0.4 * Math.sin(t * 3);
      ctx.globalAlpha = pulse;
      rect(0, 14, W, 2, '#FF4FB7');
      rect(0, 22, W, 1, '#39C6FF');
      ctx.globalAlpha = 1;
      // big pixel "CAN DIVERSIÓ"-ish sign blocks (abstract)
      for (var s = 0; s < 6; s++) { rect(112 + s * 16, 28, 12, 6, s % 2 ? '#39C6FF' : '#FFE45E'); }
      // side lanes (dimmer)
      for (var y = TOP_Y; y < H; y++) {
        var l = laneX(y, -1), r = laneX(y, 1), wdt = r - l;
        rect(l - wdt - 10, y, wdt, 1, (y % 6 < 3) ? '#5A3A22' : '#523420');
        rect(r + 10, y, wdt, 1, (y % 6 < 3) ? '#5A3A22' : '#523420');
        rect(l - 10, y, 10, 1, '#1A1433');          // gutters
        rect(r, y, 10, 1, '#1A1433');
        rect(l, y, wdt, 1, (y % 8 < 4) ? '#E0A868' : '#D69A5C'); // main lane boards
      }
      // board lines + arrows
      for (var b = -3; b <= 3; b++) {
        for (var yy = TOP_Y + 2; yy < H; yy += 2) {
          var x = 160 + b * (laneX(yy, 1) - 160) / 3.5;
          rect(x, yy, 1, 1, 'rgba(140,80,40,.35)');
        }
      }
      for (var a = -2; a <= 2; a++) {
        var ay = 128, ax = 160 + a * 12;
        rect(ax - 1, ay, 3, 1, '#8A4F25');
        rect(ax, ay - 2, 1, 2, '#8A4F25');
      }
      // pin deck
      rect(laneX(TOP_Y, -1), TOP_Y - 4, laneX(TOP_Y, 1) - laneX(TOP_Y, -1), 18, '#EBC28E');
      rect(laneX(TOP_Y, -1), TOP_Y - 6, laneX(TOP_Y, 1) - laneX(TOP_Y, -1), 2, '#16112B');
    }

    function drawPin(x, y, s, rot) {
      ctx.save();
      ctx.translate(Math.round(x), Math.round(y));
      ctx.rotate(rot);
      var w = Math.max(2, Math.round(3 * s * 1.6));
      var h = Math.max(5, Math.round(8 * s * 1.6));
      rect(-w / 2, -h, w, h, '#FFFFFF');
      rect(-w / 2, -h * .62, w, Math.max(1, h * .12), '#E5304B');
      rect(-w / 2 + w - 1, -h, 1, h, '#C9C9D6');      // shading
      rect(-w / 2 + 1, -h - 1, w - 2, 1, '#FFFFFF');   // head
      ctx.restore();
    }

    function drawBall(x, y, r) {
      ctx.fillStyle = '#2196E3';
      ctx.beginPath();
      // pixel circle: draw row by row
      for (var dy = -r; dy <= r; dy++) {
        var half = Math.round(Math.sqrt(r * r - dy * dy));
        ctx.fillRect(Math.round(x - half), Math.round(y + dy), half * 2 || 1, 1);
      }
      rect(x - r * .3, y - r * .5, Math.max(1, r * .25), Math.max(1, r * .25), '#0A3466');
      rect(x + r * .1, y - r * .55, Math.max(1, r * .25), Math.max(1, r * .25), '#0A3466');
      rect(x - r * .1, y - r * .1, Math.max(1, r * .25), Math.max(1, r * .25), '#0A3466');
      rect(x - r * .6, y - r * .7, Math.max(1, r * .3), Math.max(1, r * .2), '#9BD8FB');
    }

    var flying = null;
    function launchPins() {
      flying = PINS.map(function (p) {
        var dx = p.hx - 160;
        return {
          x: p.hx, y: p.hy,
          vx: dx * 4 + (Math.random() - .5) * 60,
          vy: -40 - Math.random() * 60,
          vr: (Math.random() - .5) * 18,
          r: 0
        };
      });
    }

    var last = 0, clock = 0, struck = false;
    function frame(dt) {
      clock = (clock + dt) % LOOP;
      var t = clock;
      drawAlley(performance.now() / 1000);

      // Pins
      if (t < HIT) {
        if (struck) { struck = false; flying = null; }
        PINS.forEach(function (p) { drawPin(p.hx, p.hy, scaleAt(p.hy), 0); });
      } else {
        if (!struck) { struck = true; launchPins(); if (strikeText) { strikeText.classList.add('is-on'); } }
        if (t > HIT + 1.3 && strikeText) { strikeText.classList.remove('is-on'); }
        if (t < LOOP - .6) {
          flying.forEach(function (p) {
            p.vy += 160 * dt;
            p.x += p.vx * dt;
            p.y += p.vy * dt;
            p.r += p.vr * dt;
            if (p.y < 70) { drawPin(p.x, p.y, scaleAt(Math.max(TOP_Y, Math.min(70, p.y))), p.r); }
          });
        } else {
          // reset: pins drop back onto the deck
          var k = (t - (LOOP - .6)) / .6;
          PINS.forEach(function (p) { drawPin(p.hx, p.hy - (1 - k) * 30, scaleAt(p.hy), 0); });
        }
      }

      // Ball: ease toward the pins, slight hook, shrinking with distance
      if (t < HIT + .35) {
        var k2 = Math.min(1, t / HIT);
        var e = 1 - Math.pow(1 - k2, 1.6);
        var by = 172 - e * (172 - 58);
        var hook = Math.sin(k2 * Math.PI) * 10 * (1 - k2 * .4);
        var bx = 160 + hook;
        if (t > HIT) { by -= (t - HIT) * 30; }
        drawBall(bx, by, Math.max(2.5, 9 * scaleAt(by)));
      }
    }

    var visible = true, running = false;
    function loop(now) {
      if (!visible) { running = false; return; }
      var dt = last ? Math.min(.05, (now - last) / 1000) : 1 / 60;
      last = now;
      frame(dt);
      window.requestAnimationFrame(loop);
    }
    function start() {
      if (running || reduceMotion) { return; }
      running = true;
      last = 0;
      window.requestAnimationFrame(loop);
    }

    if (reduceMotion) {
      clock = .8;
      frame(0);
    } else {
      if ('IntersectionObserver' in window) {
        new IntersectionObserver(function (entries) {
          visible = entries[0].isIntersecting;
          if (visible) { start(); }
        }).observe(canvas);
      }
      start();
    }
  }

  /* ---- 2. Titular focus + 6. gallery (scroll) ----------------------------- */

  var focusEls = Array.prototype.slice.call(page.querySelectorAll('[data-bo-focus]'));
  var gallery = page.querySelector('[data-bo-gallery]');
  var gStage = gallery && gallery.querySelector('.bo-gallery__stick');

  function onScroll() {
    if (reduceMotion) { return; }
    var vh = window.innerHeight;
    for (var i = 0; i < focusEls.length; i++) {
      var r = focusEls[i].getBoundingClientRect();
      var c = r.top + r.height / 2;
      var f = clamp01(Math.abs(c - vh / 2) / (vh * .55));
      focusEls[i].style.setProperty('--f', (f * f).toFixed(3));
    }
    if (gallery) {
      var gr = gallery.getBoundingClientRect();
      var g = clamp01(-gr.top / Math.max(1, gallery.offsetHeight - vh));
      gStage.style.setProperty('--g', (g * g * (3 - 2 * g)).toFixed(3));
    }
  }

  var ticking = false;
  window.addEventListener('scroll', function () {
    if (ticking) { return; }
    ticking = true;
    window.requestAnimationFrame(function () { ticking = false; onScroll(); });
  }, { passive: true });
  window.addEventListener('resize', onScroll, { passive: true });
  onScroll();

  /* ---- 3. Counters --------------------------------------------------------- */

  var counters = page.querySelectorAll('[data-bo-count]');
  function countUp(el) {
    var to = parseInt(el.getAttribute('data-bo-count'), 10);
    if (reduceMotion) { el.textContent = String(to); return; }
    var t0 = null;
    var step = function (now) {
      if (!t0) { t0 = now; }
      var k = Math.min(1, (now - t0) / 900);
      el.textContent = String(Math.round(to * (1 - Math.pow(1 - k, 3))));
      if (k < 1) { window.requestAnimationFrame(step); }
    };
    window.requestAnimationFrame(step);
  }
  if ('IntersectionObserver' in window) {
    var co = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) { countUp(e.target); co.unobserve(e.target); }
      });
    }, { threshold: .6 });
    counters.forEach(function (el) { co.observe(el); });
  } else {
    counters.forEach(countUp);
  }

  /* ---- 7. VIP booking ------------------------------------------------------ */

  var form = page.querySelector('[data-bo-vip]');
  if (!form) { return; }
  var dayIn = form.querySelector('[data-bo-day]');
  var playersOut = form.querySelector('[data-bo-players]');
  var bar = form.querySelector('[data-bo-bar]');
  var sum = form.querySelector('[data-bo-sum]');
  var sumDay = form.querySelector('[data-bo-sum-day]');
  var players = 4;

  var today = new Date();
  today.setMinutes(today.getMinutes() - today.getTimezoneOffset());
  dayIn.min = today.toISOString().slice(0, 10);

  function val(name) {
    var el = form.querySelector('input[name="' + name + '"]:checked');
    return el ? el.value : '';
  }
  function prettyDay(iso) {
    if (!iso) { return 'Tria un dia'; }
    try {
      return new Date(iso + 'T12:00:00').toLocaleDateString('ca-ES', { weekday: 'long', day: 'numeric', month: 'long' });
    } catch (e) { return iso; }
  }
  function update() {
    playersOut.textContent = String(players);
    sum.textContent = val('bo-lane') + ' · ' + val('bo-slot') + ' · ' + players + (players === 1 ? ' jugador' : ' jugadors') +
      (bar.checked ? ' · pack de bar' : '');
    sumDay.textContent = prettyDay(dayIn.value);
  }

  form.querySelectorAll('[data-bo-step]').forEach(function (b) {
    b.addEventListener('click', function () {
      players = Math.max(1, Math.min(8, players + parseInt(b.getAttribute('data-bo-step'), 10)));
      update();
    });
  });
  form.addEventListener('change', update);
  form.addEventListener('input', update);

  form.addEventListener('submit', function (e) {
    e.preventDefault();
    if (!dayIn.value) {
      dayIn.focus();
      if (dayIn.reportValidity) { dayIn.reportValidity(); }
      return;
    }
    var msg = 'Hola! Voldria reservar la pista ' + val('bo-lane') + ' el ' + prettyDay(dayIn.value) +
      ' a les ' + val('bo-slot') + ' per a ' + players + (players === 1 ? ' jugador' : ' jugadors') +
      (bar.checked ? ', amb pack de bar' : '') + '.';
    var url = page.getAttribute('data-bo-contact');
    window.location.href = url + (url.indexOf('?') === -1 ? '?' : '&') +
      'activitat=bolera&missatge=' + encodeURIComponent(msg);
  });

  update();
}());
