/**
 * site.js — Active nav link highlighting and accessible mobile menu toggle
 */

(function () {
  'use strict';

  document.addEventListener('DOMContentLoaded', function () {
    /* -- Active nav link -- */
    var rawPage = location.pathname.split('/').pop().replace(/\.html$/i, '') || 'index';
    var page = rawPage.indexOf('project-') === 0 ? 'projects' : rawPage;

    document.querySelectorAll('.navbar__links a[data-page]').forEach(function (link) {
      if (link.dataset.page === page) {
        link.classList.add('active');
        link.setAttribute('aria-current', 'page');
      }
    });

    /* -- Mobile menu toggle -- */
    var toggle = document.querySelector('.navbar__toggle');
    var navList = document.querySelector('.navbar__links');
    if (!toggle || !navList) return;

    var desktopMq = window.matchMedia('(min-width: 701px)');

    function setOpen(open) {
      navList.classList.toggle('open', open);
      toggle.setAttribute('aria-expanded', String(open));
    }

    toggle.addEventListener('click', function () {
      setOpen(!navList.classList.contains('open'));
    });

    navList.addEventListener('click', function (event) {
      if (event.target.closest('a')) setOpen(false);
    });

    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape' && navList.classList.contains('open')) {
        setOpen(false);
        toggle.focus();
      }
    });

    document.addEventListener('click', function (event) {
      if (
        navList.classList.contains('open') &&
        !navList.contains(event.target) &&
        !toggle.contains(event.target)
      ) {
        setOpen(false);
      }
    });

    desktopMq.addEventListener('change', function (event) {
      if (event.matches) setOpen(false);
    });
  });
})();
