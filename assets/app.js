(function () {
  'use strict';

  // Society list filter (home page)
  var sf = document.getElementById('socfilter');
  if (sf) {
    var cards = Array.prototype.slice.call(document.querySelectorAll(sf.getAttribute('data-filter-target')));
    var empty = document.getElementById('socempty');
    sf.addEventListener('input', function () {
      var q = sf.value.trim().toLowerCase(), shown = 0;
      cards.forEach(function (c) {
        var hit = !q || (c.getAttribute('data-search') || '').indexOf(q) !== -1;
        c.hidden = !hit;
        if (hit) shown++;
      });
      if (empty) empty.hidden = shown !== 0;
    });
  }

  // Society category page: live text search among the contacts of the ONE
  // category currently shown (picking a different category is a normal link -
  // a full server round-trip - so no other category's contacts are ever in the DOM).
  var filter = document.querySelector('[data-provider-filter]');
  var pcards = Array.prototype.slice.call(document.querySelectorAll('.pgrid .pcard'));
  var specChips = document.querySelector('[data-spec-chips]');
  if ((filter || specChips) && pcards.length) {
    var pempty = document.getElementById('pempty');
    var activeSpec = '';

    function applyFilters() {
      var q = filter ? filter.value.trim().toLowerCase() : '';
      var words = q ? q.split(/\s+/) : [];
      var shown = 0;
      pcards.forEach(function (card) {
        var hay = card.getAttribute('data-search') || '';
        var specOk = !activeSpec || (card.getAttribute('data-spec') || '') === activeSpec;
        var textOk = words.every(function (w) { return hay.indexOf(w) !== -1; });
        var ok = specOk && textOk;
        card.hidden = !ok;
        if (ok) shown++;
      });
      if (pempty) pempty.hidden = shown !== 0;
    }

    if (filter) filter.addEventListener('input', applyFilters);

    if (specChips) {
      var chipButtons = Array.prototype.slice.call(specChips.querySelectorAll('.chip'));
      specChips.addEventListener('click', function (ev) {
        var btn = ev.target.closest('.chip');
        if (!btn) return;
        chipButtons.forEach(function (b) { b.classList.toggle('is-on', b === btn); });
        activeSpec = btn.getAttribute('data-spec-val') || '';
        applyFilters();
      });
    }
  }

  // Login: only digits in mobile / otp
  ['mobile', 'otp'].forEach(function (id) {
    var el = document.getElementById(id);
    if (el) el.addEventListener('input', function () { el.value = el.value.replace(/\D/g, ''); });
  });
})();
