/**
 * site.js — Active nav link highlighting
 */

(function () {
  'use strict';

  document.addEventListener('DOMContentLoaded', function () {

    /* -- Active nav link -- */
    var page = location.pathname.split('/').pop().replace('.html', '') || 'index';
    document.querySelectorAll('.navbar__links a[data-page]').forEach(function (a) {
      if (a.dataset.page === page) a.classList.add('active');
    });

  });
})();
