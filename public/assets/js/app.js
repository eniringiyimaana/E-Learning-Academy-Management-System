/* YCBN Career & Leadership Academy — vanilla JavaScript, no external runtime dependencies */
(function () {
  'use strict';

  function qa(sel, root) { return Array.prototype.slice.call((root || document).querySelectorAll(sel)); }

  // Flash messages
  qa('[data-dismiss-flash]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var card = btn.closest('.alert');
      if (card) card.remove();
    });
  });
  if (document.getElementById('flash-stack')) {
    setTimeout(function () {
      var stack = document.getElementById('flash-stack');
      if (stack) stack.style.opacity = '0';
    }, 7000);
  }

  // Public mobile menu
  qa('[data-menu-toggle]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var menu = document.getElementById('mobile-menu');
      if (menu) menu.classList.toggle('hidden');
    });
  });

  // Dashboard sidebar
  function sidebar(open) {
    var aside = document.getElementById('app-sidebar');
    var back = document.getElementById('sidebar-backdrop');
    if (!aside) return;
    aside.style.transform = open ? 'translateX(0)' : '';
    if (back) back.classList.toggle('hidden', !open);
  }
  qa('[data-sidebar-open]').forEach(function (b) { b.addEventListener('click', function () { sidebar(true); }); });
  qa('[data-sidebar-close]').forEach(function (b) { b.addEventListener('click', function () { sidebar(false); }); });
  var backdrop = document.getElementById('sidebar-backdrop');
  if (backdrop) backdrop.addEventListener('click', function () { sidebar(false); });

  // Dropdowns
  qa('[data-dropdown-trigger]').forEach(function (trigger) {
    trigger.addEventListener('click', function (e) {
      e.stopPropagation();
      var menu = trigger.closest('[data-dropdown]').querySelector('[data-dropdown-menu]');
      if (menu) menu.classList.toggle('hidden');
    });
  });
  document.addEventListener('click', function () {
    qa('[data-dropdown-menu]').forEach(function (menu) { menu.classList.add('hidden'); });
  });

  // Confirmation dialogs
  qa('[data-confirm]').forEach(function (form) {
    form.addEventListener('submit', function (e) {
      var message = form.getAttribute('data-confirm') || 'Are you sure?';
      if (!window.confirm(message)) e.preventDefault();
    });
  });

  // Modal dialogs
  qa('[data-modal-open]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var modal = document.getElementById(btn.getAttribute('data-modal-open'));
      if (modal) modal.classList.remove('hidden');
    });
  });
  qa('[data-modal-close]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var modal = btn.closest('[data-modal]');
      if (modal) modal.classList.add('hidden');
    });
  });

  // Table filtering
  qa('[data-table-search]').forEach(function (input) {
    input.addEventListener('input', function () {
      var target = document.getElementById(input.getAttribute('data-table-search'));
      if (!target) return;
      var term = input.value.toLowerCase();
      qa('tbody tr', target).forEach(function (row) {
        row.style.display = row.textContent.toLowerCase().indexOf(term) > -1 ? '' : 'none';
      });
    });
  });

  // Select-all checkboxes
  qa('[data-select-all]').forEach(function (master) {
    master.addEventListener('change', function () {
      var target = document.getElementById(master.getAttribute('data-select-all'));
      if (!target) return;
      qa('input[type=checkbox][data-row-check]', target).forEach(function (box) { box.checked = master.checked; });
    });
  });

  // Image preview for upload fields
  qa('input[type=file][data-preview]').forEach(function (input) {
    input.addEventListener('change', function () {
      var target = document.getElementById(input.getAttribute('data-preview'));
      if (!target || !input.files[0]) return;
      var reader = new FileReader();
      reader.onload = function (ev) { target.src = ev.target.result; target.classList.remove('hidden'); };
      reader.readAsDataURL(input.files[0]);
    });
  });

  // Countdown timer for examinations
  qa('[data-countdown]').forEach(function (el) {
    var seconds = parseInt(el.getAttribute('data-countdown'), 10) || 0;
    var form = document.getElementById(el.getAttribute('data-countdown-form') || 'exam-form');
    var tick = setInterval(function () {
      seconds--;
      if (seconds < 0) seconds = 0;
      var h = Math.floor(seconds / 3600);
      var m = Math.floor((seconds % 3600) / 60);
      var s = seconds % 60;
      el.textContent = (h ? String(h).padStart(2, '0') + ':' : '') + String(m).padStart(2, '0') + ':' + String(s).padStart(2, '0');
      if (seconds <= 300) el.classList.add('text-rose-600');
      if (seconds === 0) {
        clearInterval(tick);
        if (form) {
          var flag = document.createElement('input');
          flag.type = 'hidden'; flag.name = 'auto_submitted'; flag.value = '1';
          form.appendChild(flag);
          form.submit();
        }
      }
    }, 1000);
  });

  // Character counters
  qa('[data-char-count]').forEach(function (el) {
    var field = document.getElementById(el.getAttribute('data-char-count'));
    if (!field) return;
    var update = function () { el.textContent = field.value.length; };
    field.addEventListener('input', update);
    update();
  });
})();
