(function () {
  const themeToggle = document.getElementById('themeToggle');
  const themeIcon = themeToggle?.querySelector('i');
  const themeLabel = themeToggle?.querySelector('.theme-toggle-label');

  function applyTheme(theme, persist) {
    const isDark = theme === 'dark';
    document.documentElement.dataset.theme = isDark ? 'dark' : 'light';
    document.documentElement.dataset.bsTheme = isDark ? 'dark' : 'light';
    if (window.Chart) {
      Chart.defaults.color = isDark ? '#d4d4d8' : '#666';
      Chart.defaults.borderColor = isDark ? 'rgba(255,255,255,0.12)' : 'rgba(0,0,0,0.1)';
      Chart.defaults.scale.ticks.color = isDark ? '#d4d4d8' : '#666';
      Chart.defaults.scale.grid.color = isDark ? 'rgba(255,255,255,0.08)' : 'rgba(0,0,0,0.1)';
      Chart.defaults.plugins.legend.labels.color = isDark ? '#d4d4d8' : '#666';
      Object.values(Chart.instances || {}).forEach(function (chart) { chart.update('none'); });
    }
    themeToggle?.setAttribute('aria-pressed', String(isDark));
    const nextLabel = isDark ? themeToggle?.dataset.lightLabel : themeToggle?.dataset.darkLabel;
    if (nextLabel) {
      themeToggle.setAttribute('aria-label', nextLabel);
      themeToggle.setAttribute('title', nextLabel);
    }
    if (themeIcon) themeIcon.className = isDark ? 'bi bi-sun' : 'bi bi-moon-stars';
    if (themeLabel) themeLabel.textContent = isDark ? themeToggle.dataset.lightLabel : themeToggle.dataset.darkLabel;
    if (persist) {
      try { localStorage.setItem('cnm-theme', isDark ? 'dark' : 'light'); } catch (_) {}
    }
  }

  applyTheme(document.documentElement.dataset.theme, false);
  themeToggle?.addEventListener('click', function () {
    applyTheme(document.documentElement.dataset.theme === 'dark' ? 'light' : 'dark', true);
    window.location.reload();
  });

  const sidebar = document.getElementById('adminSidebar');
  const backdrop = document.getElementById('sidebarBackdrop');
  const toggle = document.getElementById('sidebarToggle');

  function closeSidebar() {
    sidebar?.classList.remove('show');
    backdrop?.classList.remove('show');
  }

  function openSidebar() {
    sidebar?.classList.add('show');
    backdrop?.classList.add('show');
  }

  toggle?.addEventListener('click', function () {
    if (sidebar?.classList.contains('show')) closeSidebar();
    else openSidebar();
  });

  backdrop?.addEventListener('click', closeSidebar);

  document.querySelectorAll('[data-confirm]').forEach(function (el) {
    el.addEventListener('click', function (e) {
      const message = el.getAttribute('data-confirm') || 'Are you sure?';
      if (!window.confirm(message)) {
        e.preventDefault();
      }
    });
  });
})();
