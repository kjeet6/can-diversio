/* Can Diversió — fast, one-per-session entrance animation. */
(function () {
  'use strict';

  var root = document.documentElement;
  var intro = document.querySelector('[data-cd-site-intro]');
  var video = intro ? intro.querySelector('[data-cd-intro-video]') : null;
  var skip = intro ? intro.querySelector('[data-cd-intro-skip]') : null;
  var storageKey = 'cdIntroSeen:v1';
  var finished = false;
  var fallbackTimer = 0;

  if (!intro || !root.classList.contains('cd-intro-pending')) {
    if (intro) { intro.remove(); }
    return;
  }

  document.body.classList.add('cd-intro-active');

  try { window.sessionStorage.setItem(storageKey, '1'); } catch (error) {}

  function finish() {
    if (finished) { return; }
    finished = true;
    window.clearTimeout(fallbackTimer);
    intro.classList.add('is-leaving');
    document.body.classList.remove('cd-intro-active');
    root.classList.remove('cd-intro-pending');
    window.setTimeout(function () { intro.remove(); }, 450);
  }

  if (skip) { skip.addEventListener('click', finish); }

  if (!video) {
    finish();
    return;
  }

  video.addEventListener('ended', finish, { once: true });
  video.addEventListener('error', finish, { once: true });

  var playAttempt = video.play();
  if (playAttempt && typeof playAttempt.then === 'function') {
    playAttempt.then(function () {
      intro.classList.add('is-playing');
    }).catch(finish);
  } else {
    intro.classList.add('is-playing');
  }

  // Never leave navigation blocked, even if the media event is lost.
  fallbackTimer = window.setTimeout(finish, 5200);
}());
