/* ==========================================================================
   Can Diversió — header bar + full-screen menu
   Markup: templates/_partials/header.tpl. Styles: assets/css/cd-nav.css.

   • Opens the menu as a circle growing out of the MENÚ button.
   • Focus is moved into the menu, trapped while it is open, and handed back
     to the button on close (Esc, the X, or following a link).
   • Turns the bar solid once the page scrolls; inner pages start solid.
   ========================================================================== */

(function () {
  'use strict';

  /* ---- Language dropdown -------------------------------------------------
     Markup: modules/ps_languageselector/ps_languageselector.tpl. The list is
     plain links; this only adds open/close, Esc and outside-click. */

  var lang = document.querySelector('[data-cd-lang]');
  if (lang) {
    var langBtn = lang.querySelector('.cd-lang__btn');
    var setLang = function (open) {
      lang.classList.toggle('is-open', open);
      langBtn.setAttribute('aria-expanded', open ? 'true' : 'false');
    };
    lang.classList.add('is-ready');
    langBtn.addEventListener('click', function (e) {
      e.stopPropagation();
      setLang(!lang.classList.contains('is-open'));
    });
    document.addEventListener('click', function (e) {
      if (!lang.contains(e.target)) { setLang(false); }
    });
    lang.addEventListener('keydown', function (e) {
      if (e.key === 'Escape') {
        setLang(false);
        langBtn.focus();
      }
    });
    lang.addEventListener('focusout', function (e) {
      if (!lang.contains(e.relatedTarget)) { setLang(false); }
    });
  }

  var bar = document.querySelector('[data-cd-bar]');
  var nav = document.querySelector('[data-cd-nav]');
  if (!bar || !nav) { return; }

  var openBtn = bar.querySelector('[data-cd-nav-open]');
  // Any [data-cd-nav-open] opens the menu (the bar's MENÚ, the home's
  // DESCOBREIX…); the circle grows from, and focus returns to, the one used.
  var openers = document.querySelectorAll('[data-cd-nav-open]');
  var trigger = openBtn;
  var closeBtn = nav.querySelector('[data-cd-nav-close]');
  var isHome = document.body.id === 'index';

  /* ---- Solid bar on scroll ---------------------------------------------- */

  /* Tone: look at what is painted under the middle of the bar and use ink
     words over light backgrounds. Walks the stack under that point (the bar
     itself excluded) to the first element with an opaque background colour,
     or the base layer of a background gradient. */
  function parseRgb(str) {
    var m = str && str.match(/rgba?\(([^)]+)\)/g);
    if (!m) { return null; }
    var last = m[m.length - 1].match(/[\d.]+/g).map(Number);
    return { r: last[0], g: last[1], b: last[2], a: last.length > 3 ? last[3] : 1 };
  }

  function lightUnderBar() {
    var y = Math.round(bar.offsetHeight / 2);
    var xs = [window.innerWidth * 0.25, window.innerWidth * 0.5, window.innerWidth * 0.75];
    var votes = 0;
    for (var i = 0; i < xs.length; i++) {
      var stack = document.elementsFromPoint ? document.elementsFromPoint(xs[i], y) : [];
      for (var j = 0; j < stack.length; j++) {
        var el = stack[j];
        if (bar.contains(el) || nav.contains(el)) { continue; }
        var cs = window.getComputedStyle(el);
        var c = parseRgb(cs.backgroundColor);
        if (!c || c.a < 0.5) {
          // Gradients: judge by their last (base) colour stop.
          var img = cs.backgroundImage;
          c = img && img.indexOf('gradient') !== -1 ? parseRgb(img) : null;
        }
        if (c && c.a >= 0.5) {
          var lum = (0.299 * c.r + 0.587 * c.g + 0.114 * c.b) / 255;
          if (lum > 0.62) { votes++; }
          break;
        }
      }
    }
    return votes >= 2;
  }

  var ticking = false;
  function updateBar() {
    ticking = false;
    bar.classList.toggle('is-solid', !isHome || window.pageYOffset > 40);
    bar.classList.toggle('is-ink', lightUnderBar());
  }
  window.addEventListener('load', updateBar);
  window.addEventListener('resize', updateBar, { passive: true });
  window.addEventListener('scroll', function () {
    if (!ticking) {
      ticking = true;
      window.requestAnimationFrame(updateBar);
    }
  }, { passive: true });
  updateBar();

  /* ---- Open / close ------------------------------------------------------- */

  function focusables() {
    return nav.querySelectorAll('a[href], button:not([disabled]), select, [tabindex]:not([tabindex="-1"])');
  }

  function open(e) {
    trigger = (e && e.currentTarget) || openBtn;
    // Grow the reveal circle from the centre of the button that was used.
    var r = trigger.getBoundingClientRect();
    nav.style.setProperty('--cd-nav-x', (r.left + r.width / 2) + 'px');
    nav.style.setProperty('--cd-nav-y', (r.top + r.height / 2) + 'px');

    nav.removeAttribute('inert');
    nav.setAttribute('aria-hidden', 'false');
    nav.classList.add('is-open');
    trigger.setAttribute('aria-expanded', 'true');
    document.body.classList.add('cd-nav-open');
    closeBtn.focus({ preventScroll: true });
    document.addEventListener('keydown', onKey);
  }

  function close(returnFocus) {
    nav.classList.remove('is-open');
    nav.setAttribute('aria-hidden', 'true');
    nav.setAttribute('inert', '');
    trigger.setAttribute('aria-expanded', 'false');
    document.body.classList.remove('cd-nav-open');
    document.removeEventListener('keydown', onKey);
    if (returnFocus) { trigger.focus({ preventScroll: true }); }
  }

  function onKey(e) {
    if (e.key === 'Escape') {
      close(true);
      return;
    }
    if (e.key !== 'Tab') { return; }

    var items = focusables();
    if (!items.length) { return; }
    var first = items[0];
    var last = items[items.length - 1];
    if (e.shiftKey && document.activeElement === first) {
      e.preventDefault();
      last.focus();
    } else if (!e.shiftKey && document.activeElement === last) {
      e.preventDefault();
      first.focus();
    }
  }

  for (var o = 0; o < openers.length; o++) { openers[o].addEventListener('click', open); }
  closeBtn.addEventListener('click', function () { close(true); });

  // Same-page anchors (Bolera, Preus on the home) never reload the page, so
  // the menu has to close itself before the browser scrolls.
  nav.addEventListener('click', function (e) {
    var link = e.target.closest('a[href]');
    if (!link) { return; }
    if (link.hasAttribute('data-cd-pending')) {
      e.preventDefault();
      return;
    }
    close(false);
  });
}());

/* ==========================================================================
   Custom cursor (site-wide): a little rocket
   • points the way you move and lights its engine when you go fast;
   • leaves a trail of brand-coloured stardust (one fixed canvas);
   • grows, with a pulsing ring, over anything clickable;
   • bursts into confetti on click.
   Text fields keep the native I-beam. Fine pointers only; off with reduced
   motion. Styles: cd-global.css (Custom cursor).
   ========================================================================== */
(function () {
  'use strict';
  if (!window.matchMedia('(pointer: fine)').matches ||
      window.matchMedia('(prefers-reduced-motion: reduce)').matches) { return; }

  var root = document.documentElement;
  var COLORS = ['#FFC627', '#F25FC6', '#3EAAE8', '#E9FF70', '#B57BE0', '#ffffff'];
  var HOT = 'a, button, [role="button"], [role="radio"], label, summary, select, input[type="range"], input[type="radio"], input[type="checkbox"], .pk-plus';
  var TEXT = 'input:not([type="range"]):not([type="radio"]):not([type="checkbox"]):not([type="button"]):not([type="submit"]), textarea, [contenteditable="true"]';

  var el = document.createElement('div');
  el.className = 'cd-cursor';
  el.setAttribute('aria-hidden', 'true');
  el.innerHTML =
    '<span class="cd-cursor__ring"></span>' +
    '<span class="cd-cursor__ship">' +
      '<svg class="cd-cursor__flame" viewBox="0 0 20 30"><path d="M10 0c6 8 6 18 0 30C4 18 4 8 10 0z" fill="#FFC627"/><path d="M10 6c3 5 3 11 0 18-3-7-3-13 0-18z" fill="#fff"/></svg>' +
      '<svg class="cd-cursor__rocket" viewBox="0 0 40 64">' +
        '<path d="M10 40 2 54l10-3zM30 40l8 14-10-3z" fill="#F25FC6" stroke="#1B0F4A" stroke-width="2.5" stroke-linejoin="round"/>' +
        '<path d="M20 2c9 9 12 22 11 36-.5 6-2 10-3 12H12c-1-2-2.5-6-3-12C8 24 11 11 20 2z" fill="#fff" stroke="#1B0F4A" stroke-width="2.5" stroke-linejoin="round"/>' +
        '<path d="M20 2c4.5 4.5 7.5 9.5 9 15H11c1.5-5.5 4.5-10.5 9-15z" fill="#E5304B" stroke="#1B0F4A" stroke-width="2.5" stroke-linejoin="round"/>' +
        '<circle cx="20" cy="27" r="5" fill="#3EAAE8" stroke="#1B0F4A" stroke-width="2.5"/>' +
      '</svg>' +
    '</span>';
  document.body.appendChild(el);

  var canvas = document.createElement('canvas');
  canvas.className = 'cd-cursor-trail';
  canvas.setAttribute('aria-hidden', 'true');
  document.body.appendChild(canvas);
  var ctx = canvas.getContext('2d');
  var dpr = Math.min(window.devicePixelRatio || 1, 2);
  function size() {
    canvas.width = window.innerWidth * dpr;
    canvas.height = window.innerHeight * dpr;
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
  }
  size();
  window.addEventListener('resize', size, { passive: true });

  var x = -100, y = -100, sx = -100, sy = -100, angle = 0, speed = 0;
  var shown = false;
  var parts = [];

  function star(px, py, vx, vy, life, r) {
    parts.push({ x: px, y: py, vx: vx, vy: vy, life: life, max: life, r: r,
                 c: COLORS[(Math.random() * COLORS.length) | 0], spin: Math.random() * 6 });
  }

  window.addEventListener('pointermove', function (e) {
    if (e.pointerType !== 'mouse') { return; }
    x = e.clientX;
    y = e.clientY;
    if (!shown) {
      shown = true;
      sx = x;
      sy = y;
      root.classList.add('cd-cursor-on');
    }
    var t = e.target;
    var inText = !!(t.closest && t.closest(TEXT));
    root.classList.toggle('cd-cursor-text', inText);
    root.classList.toggle('cd-cursor-hot', !inText && !!(t.closest && t.closest(HOT)));
  }, { passive: true });

  document.addEventListener('mouseleave', function () { root.classList.add('cd-cursor-out'); });
  document.addEventListener('mouseenter', function () { root.classList.remove('cd-cursor-out'); });

  window.addEventListener('pointerdown', function (e) {
    if (e.pointerType !== 'mouse') { return; }
    root.classList.add('cd-cursor-down');
    for (var i = 0; i < 18; i++) {
      var a = Math.random() * Math.PI * 2;
      var v = 2 + Math.random() * 4;
      star(e.clientX, e.clientY, Math.cos(a) * v, Math.sin(a) * v - 1, 40 + Math.random() * 20, 2.5 + Math.random() * 3);
    }
  });
  window.addEventListener('pointerup', function () { root.classList.remove('cd-cursor-down'); });

  function drawStar(p) {
    var k = p.life / p.max;
    ctx.save();
    ctx.globalAlpha = k;
    ctx.translate(p.x, p.y);
    ctx.rotate(p.spin);
    ctx.fillStyle = p.c;
    var r = p.r * (0.5 + k * 0.5);
    ctx.beginPath();
    for (var i = 0; i < 4; i++) {
      ctx.rotate(Math.PI / 2);
      ctx.lineTo(0, -r);
      ctx.lineTo(r * 0.28, -r * 0.28);
    }
    ctx.closePath();
    ctx.fill();
    ctx.restore();
  }

  (function loop() {
    var px = sx, py = sy;
    sx += (x - sx) * 0.35;
    sy += (y - sy) * 0.35;
    var dx = sx - px, dy = sy - py;
    speed += (Math.sqrt(dx * dx + dy * dy) - speed) * 0.2;
    if (speed > 0.6) {
      // Nose points where you are heading (+90°: the art points up).
      var target = Math.atan2(dy, dx) * 180 / Math.PI + 90;
      var diff = ((target - angle + 540) % 360) - 180;
      angle += diff * 0.25;
    }
    el.style.transform = 'translate3d(' + sx.toFixed(1) + 'px,' + sy.toFixed(1) + 'px,0)';
    el.style.setProperty('--a', angle.toFixed(1) + 'deg');
    el.style.setProperty('--thrust', Math.min(1, speed / 14).toFixed(2));

    // Stardust from the tail while moving.
    if (shown && speed > 1.5 && !root.classList.contains('cd-cursor-text')) {
      var rad = (angle - 90) * Math.PI / 180;
      var tx = sx - Math.cos(rad) * 18, ty = sy - Math.sin(rad) * 18;
      star(tx + (Math.random() - .5) * 6, ty + (Math.random() - .5) * 6,
           -Math.cos(rad) * 0.8 + (Math.random() - .5), -Math.sin(rad) * 0.8 + (Math.random() - .5),
           26 + Math.random() * 14, 2 + Math.random() * 2.5);
    }

    ctx.clearRect(0, 0, canvas.width, canvas.height);
    for (var i = parts.length - 1; i >= 0; i--) {
      var p = parts[i];
      p.life--;
      if (p.life <= 0) { parts.splice(i, 1); continue; }
      p.x += p.vx;
      p.y += p.vy;
      p.vy += 0.06;
      p.vx *= 0.97;
      p.spin += 0.1;
      drawStar(p);
    }
    window.requestAnimationFrame(loop);
  }());
}());

/* ==========================================================================
   Guided tour — only when the visitor arrived by scrolling from the home
   page (cd-home.js sets sessionStorage "cd-tour"). Order = menu order:
   Parc infantil → Qui som → Contacte → Preus.

   At the bottom of a page the next page "peeks" in as a sheet dressed like
   its hero (same colour, title and type). Scrolling on pulls the sheet up
   with the wheel/finger; let go before halfway and it springs back, past
   halfway it finishes rising and the next page opens on the same colour,
   so it reads as one long page. Clicking any link ends the tour.
   ========================================================================== */

(function () {
  'use strict';

  var KEY = 'cd-tour';
  var IN = 'cd-tour-in';
  function store(k, v) { try { if (v === null) { window.sessionStorage.removeItem(k); } else { window.sessionStorage.setItem(k, v); } } catch (e) {} }
  function read(k) { try { return window.sessionStorage.getItem(k); } catch (e) { return null; } }

  var root = document.documentElement;
  var reduce = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  // Each stop dressed as its own hero, so the hand-over matches what loads.
  var LOOKS = [
    { title: 'Parc infantil', bg: '#0B1240', fg: '#fff', font: 'fun' },
    { title: 'Qui som', bg: 'color(display-p3 .016 .576 .835)', fg: '#fff', font: 'fun' },
    { title: 'Contacte', bg: '#C755A5', fg: '#fff', font: 'fun' },
    { title: 'Preus', bg: '#FBF7F1', fg: '#1B0F4A', font: 'poster' }
  ];

  // Arrival: a cover in the same colour the previous page rose into, lifted
  // away so the hero underneath appears to have simply scrolled into place.
  var arriving = read(IN);
  if (arriving !== null) {
    store(IN, null);
    var look = LOOKS[parseInt(arriving, 10)];
    if (look && !reduce) {
      var cover = document.createElement('div');
      cover.className = 'cd-tour-cover';
      cover.style.background = look.bg;
      document.body.appendChild(cover);
      window.requestAnimationFrame(function () {
        window.requestAnimationFrame(function () { cover.classList.add('is-off'); });
      });
      window.setTimeout(function () { cover.remove(); }, 900);
    }
  }

  // A real click on a link is the visitor choosing where to go: tour over.
  document.addEventListener('click', function (e) {
    var a = e.target.closest && e.target.closest('a[href]');
    if (a && !a.hasAttribute('data-cd-tour-next')) { store(KEY, null); }
  }, true);

  if (read(KEY) !== '1' || document.body.id === 'index') { return; }

  var links = Array.prototype.slice.call(document.querySelectorAll('.cd-nav__link'));
  var here = window.location.pathname.replace(/\/$/, '');
  var idx = -1;
  links.forEach(function (a, i) {
    try { if (new URL(a.href).pathname.replace(/\/$/, '') === here) { idx = i; } } catch (e) {}
  });
  if (idx === -1) { store(KEY, null); return; }
  var next = links[idx + 1];
  if (!next) { store(KEY, null); return; }   // last stop (Preus)
  var nextIdx = idx + 1;
  var nl = LOOKS[nextIdx] || { title: next.textContent.trim(), bg: '#2196E3', fg: '#fff', font: 'fun' };

  var sheet = document.createElement('a');
  sheet.className = 'cd-tour cd-tour--' + nl.font;
  sheet.href = next.href;
  sheet.setAttribute('data-cd-tour-next', '');
  sheet.style.setProperty('--tb', nl.bg);
  sheet.style.setProperty('--tf', nl.fg);
  sheet.innerHTML = '<span class="cd-tour__tab">Següent <b aria-hidden="true">↑</b></span>' +
    '<span class="cd-tour__title">' + nl.title + '</span>';
  document.body.appendChild(sheet);

  // p: 0 = only the tab peeks, 1 = sheet covers the screen.
  var target = 0, p = 0, vel = 0, shown = false, going = false, idleT = null, animT = null, raf = null;

  function atBottom() {
    return window.innerHeight + window.scrollY >= root.scrollHeight - 4;
  }
  function render() {
    sheet.style.setProperty('--p', p.toFixed(4));
    sheet.classList.toggle('is-on', shown);
  }
  function tick() {
    // Critically-damped-ish spring toward target.
    var k = going ? 0.09 : 0.16;
    vel = vel * 0.62 + (target - p) * k;
    p += vel;
    if (p < 0) { p = 0; vel = 0; }
    render();
    if (going && p > 0.995) {
      store(IN, String(nextIdx));
      window.location.href = next.href;
      return;
    }
    if (Math.abs(target - p) > 0.0008 || Math.abs(vel) > 0.0008) { raf = window.requestAnimationFrame(tick); }
    else { raf = null; }
  }
  function kick() { if (!raf) { raf = window.requestAnimationFrame(tick); } }

  function go() {
    if (going) { return; }
    going = true;
    if (reduce) { store(IN, String(nextIdx)); window.location.href = next.href; return; }
    target = 1;
    kick();
  }
  function release() {
    if (going) { return; }
    if (target >= 0.5) { go(); } else { target = 0; kick(); }
  }
  function pull(amount) {
    if (going || document.body.classList.contains('cd-nav-open') || !atBottom()) { return; }
    // Rubber band: harder to pull the further it goes.
    target = Math.max(0, Math.min(1, target + amount * (1 - target * 0.55)));
    kick();
    window.clearTimeout(idleT);
    idleT = window.setTimeout(release, 220);
  }
  function push(amount) {   // scrolling back up lowers the sheet
    if (going || target <= 0) { return; }
    target = Math.max(0, target - amount);
    kick();
  }

  sheet.addEventListener('click', function (e) { e.preventDefault(); go(); });

  function onScroll() {
    var b = atBottom();
    if (b !== shown) {
      shown = b;
      if (!b && !going) { target = 0; kick(); }
      sheet.classList.add('is-anim');
      window.clearTimeout(animT);
      animT = window.setTimeout(function () { sheet.classList.remove('is-anim'); }, 500);
      render();
    }
  }
  window.addEventListener('scroll', onScroll, { passive: true });
  window.addEventListener('resize', onScroll, { passive: true });
  onScroll();

  window.addEventListener('wheel', function (e) {
    var d = Math.max(-140, Math.min(140, e.deltaY));
    if (d > 0) { pull(d / window.innerHeight * 1.6); }
    else if (d < 0) { push(-d / window.innerHeight * 2); }
  }, { passive: true });

  var ty = null;
  window.addEventListener('touchstart', function (e) { ty = e.touches[0].clientY; }, { passive: true });
  window.addEventListener('touchmove', function (e) {
    if (ty === null) { return; }
    var d = ty - e.touches[0].clientY;
    ty = e.touches[0].clientY;
    if (d > 0) { pull(d / window.innerHeight * 1.8); } else { push(-d / window.innerHeight * 2); }
  }, { passive: true });
  window.addEventListener('touchend', function () { ty = null; release(); }, { passive: true });

  window.addEventListener('keydown', function (e) {
    if (['ArrowDown', 'PageDown', ' ', 'End'].indexOf(e.key) !== -1 &&
        !(e.target && e.target.closest && e.target.closest('input, select, textarea, button')) && atBottom()) {
      go();
    }
  });

  window.addEventListener('pageshow', function (e) {
    if (e.persisted) { going = false; target = 0; p = 0; vel = 0; render(); }
  });
}());
