/* ==========================================================================
   Can Diversió — CONTACTE behaviour
   Markup: templates/contact.tpl · Styles: assets/css/cd-contact.css

     • Smooth scroll (Lenis, vendor/lenis — MIT).
     • El vol (mini): the paper plane loops the dashed route while the strip
       is on screen; the flown part is inked in and each stop pops up as the
       plane reaches it.
     • Tags: "Us escric per…" prefills the message (also from ?activitat=).
     • Sending: the letter flies off before the form is actually submitted.
   ========================================================================== */

(function () {
  'use strict';

  var page = document.querySelector('.cd-ct');
  if (!page) { return; }

  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  function clamp01(v) { return v < 0 ? 0 : (v > 1 ? 1 : v); }

  if (!reduceMotion && typeof window.Lenis === 'function') {
    var lenis = new window.Lenis({ duration: 1.15, smoothWheel: true, wheelMultiplier: .9 });
    var raf = function (time) {
      lenis.raf(time);
      window.requestAnimationFrame(raf);
    };
    window.requestAnimationFrame(raf);
  }

  /* ---- El vol -------------------------------------------------------------- */

  var flight = page.querySelector('[data-ct-flight]');
  if (flight && !reduceMotion) {
    var stage = flight.querySelector('[data-ct-sky]');
    var path = flight.querySelector('[data-ct-path]');
    var done = flight.querySelector('[data-ct-done]');
    var plane = flight.querySelector('[data-ct-plane]');
    var stops = Array.prototype.slice.call(flight.querySelectorAll('[data-ct-stop]'));
    var total = path.getTotalLength();
    var stopAt = [];

    // Where along the route each stop sits (closest sampled point).
    var VB_W = 1200;
    var VB_H = 600;
    stops.forEach(function (st) {
      var tx = parseFloat(st.style.getPropertyValue('--x')) / 100 * VB_W;
      var ty = parseFloat(st.style.getPropertyValue('--y')) / 100 * VB_H;
      var best = 0;
      var bestD = Infinity;
      for (var i = 0; i <= 200; i++) {
        var pt = path.getPointAtLength(total * i / 200);
        var d = (pt.x - tx) * (pt.x - tx) + (pt.y - ty) * (pt.y - ty);
        if (d < bestD) { bestD = d; best = i / 200; }
      }
      stopAt.push(best);
    });

    // Mini version: the plane loops the route on its own (one lap every
    // 7 s) while the strip is on screen; stops pop up as it passes them.
    var LAP = 7000;
    var draw = function (at) {
      var w = stage.clientWidth;
      var h = stage.clientHeight;
      var here = path.getPointAtLength(total * at);
      var ahead = path.getPointAtLength(Math.min(total, total * at + 4));
      var behind = path.getPointAtLength(Math.max(0, total * at - 4));
      var angle = Math.atan2((ahead.y - behind.y) * h / VB_H, (ahead.x - behind.x) * w / VB_W) * 180 / Math.PI;
      plane.style.setProperty('--px', (here.x / VB_W * w).toFixed(1) + 'px');
      plane.style.setProperty('--py', (here.y / VB_H * h).toFixed(1) + 'px');
      // The plane art points up-right (≈ −20°); turn it to follow the route.
      plane.style.setProperty('--pa', (angle + 20).toFixed(1) + 'deg');
      done.style.strokeDasharray = at.toFixed(4) + ' 1';
      for (var i = 0; i < stops.length; i++) {
        stops[i].classList.toggle('is-on', at >= stopAt[i] - 0.02);
      }
    };

    var visible = false;
    var running = false;
    var t0 = 0;
    var loop = function (now) {
      if (!visible) { running = false; return; }
      if (!t0) { t0 = now; }
      draw(((now - t0) % LAP) / LAP);
      window.requestAnimationFrame(loop);
    };
    if ('IntersectionObserver' in window) {
      new IntersectionObserver(function (entries) {
        visible = entries[0].isIntersecting;
        if (visible && !running) {
          running = true;
          t0 = 0;
          window.requestAnimationFrame(loop);
        }
      }).observe(flight);
    } else {
      draw(1);
    }
  } else if (flight) {
    flight.querySelectorAll('[data-ct-stop]').forEach(function (st) { st.classList.add('is-on'); });
  }

  /* ---- Tags → message ------------------------------------------------------ */

  var box = page.querySelector('textarea[name="message"]');
  var status = page.querySelector('#ct-form-status');
  if (status) {
    var result = new URLSearchParams(window.location.search).get('estat');
    var message = {
      sent: 'Consulta enviada. Et respondrem tan aviat com puguem.',
      invalid: 'Revisa les dades del formulari i torna-ho a provar.',
      error: 'No hem pogut enviar la consulta. Truca’ns al 621 19 53 98.'
    }[result];
    if (message) {
      status.textContent = message;
      status.hidden = false;
      status.classList.toggle('ct-form__status--error', result !== 'sent');
    }
  }
  var tags = Array.prototype.slice.call(page.querySelectorAll('[data-ct-tag]'));
  var PREFIX = 'Hola! Us escric per ';

  function applyTag(tag) {
    tags.forEach(function (t) {
      var on = t === tag;
      t.classList.toggle('is-on', on);
      t.setAttribute('aria-pressed', on ? 'true' : 'false');
    });
    if (!box) { return; }
    var line = PREFIX + tag.getAttribute('data-ct-tag') + '. ';
    // Replace our own greeting if it is there; never overwrite what they typed.
    if (!box.value || box.value.indexOf(PREFIX) === 0) {
      var rest = box.value.indexOf(PREFIX) === 0 ? box.value.replace(/^Hola! Us escric per [^.]*\.\s*/, '') : '';
      box.value = line + rest;
    }
  }

  tags.forEach(function (t) {
    t.addEventListener('click', function () {
      applyTag(t);
      if (box) { box.focus(); }
    });
  });
  var preset = tags.filter(function (t) { return t.classList.contains('is-on'); })[0];
  if (preset && box && !box.value) { applyTag(preset); }

  /* ---- Sending: the letter flies off, then the real submit ----------------- */

  var letter = page.querySelector('.ct-letter');
  var form = letter && letter.querySelector('form');
  if (form && !reduceMotion && typeof form.requestSubmit === 'function') {
    var flying = false;
    form.addEventListener('submit', function (e) {
      if (flying) { return; }
      if (!form.checkValidity()) { return; }
      e.preventDefault();
      flying = true;
      var btn = form.querySelector('[type="submit"]');
      letter.classList.add('is-sent');
      window.setTimeout(function () { form.requestSubmit(btn); }, 800);
    });
  }
}());
