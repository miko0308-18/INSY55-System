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

  document.querySelectorAll('.inventory-product-search').forEach(function (input, inputIndex) {
    const suggestions = input.parentElement.querySelector('.product-suggestions');
    if (!suggestions) return;

    const options = Array.from(suggestions.querySelectorAll('.product-suggestion'));
    const emptyMessage = suggestions.querySelector('.product-suggestions-empty');
    const suggestionsId = 'inventory-product-suggestions-' + inputIndex;
    let activeIndex = -1;
    let visibleOptions = [];

    suggestions.id = suggestionsId;
    input.setAttribute('role', 'combobox');
    input.setAttribute('aria-autocomplete', 'list');
    input.setAttribute('aria-controls', suggestionsId);
    input.setAttribute('aria-expanded', 'false');

    function closeSuggestions() {
      suggestions.hidden = true;
      input.setAttribute('aria-expanded', 'false');
      input.removeAttribute('aria-activedescendant');
      activeIndex = -1;
      options.forEach(function (option) {
        option.setAttribute('aria-selected', 'false');
        option.classList.remove('active');
      });
    }

    function renderSuggestions() {
      const query = input.value.trim().toLocaleLowerCase();
      visibleOptions = [];
      options.forEach(function (option) {
        const matches = option.textContent.trim().toLocaleLowerCase().includes(query);
        option.hidden = !matches || visibleOptions.length >= 10;
        option.setAttribute('aria-selected', 'false');
        option.classList.remove('active');
        if (!option.hidden) visibleOptions.push(option);
      });
      if (emptyMessage) emptyMessage.hidden = visibleOptions.length > 0;
      activeIndex = -1;
      input.removeAttribute('aria-activedescendant');
      suggestions.hidden = false;
      input.setAttribute('aria-expanded', 'true');
    }

    function setActiveSuggestion(index) {
      if (!visibleOptions.length) return;
      activeIndex = Math.max(0, Math.min(index, visibleOptions.length - 1));
      visibleOptions.forEach(function (option, optionIndex) {
        const isActive = optionIndex === activeIndex;
        option.setAttribute('aria-selected', isActive ? 'true' : 'false');
        option.classList.toggle('active', isActive);
      });
      input.setAttribute('aria-activedescendant', visibleOptions[activeIndex].id);
      visibleOptions[activeIndex].scrollIntoView({ block: 'nearest' });
    }

    options.forEach(function (option, optionIndex) {
      option.id = suggestionsId + '-option-' + optionIndex;
      option.addEventListener('mousedown', function (event) {
        event.preventDefault();
      });
      option.addEventListener('click', function () {
        input.value = option.textContent.trim();
        closeSuggestions();
        input.focus();
      });
    });

    input.addEventListener('focus', renderSuggestions);
    input.addEventListener('input', renderSuggestions);
    input.addEventListener('keydown', function (event) {
      if (event.key === 'ArrowDown') {
        if (suggestions.hidden) renderSuggestions();
        setActiveSuggestion(activeIndex + 1);
        event.preventDefault();
      } else if (event.key === 'ArrowUp') {
        if (suggestions.hidden) renderSuggestions();
        setActiveSuggestion(activeIndex < 0 ? 0 : activeIndex - 1);
        event.preventDefault();
      } else if (event.key === 'Enter' && !suggestions.hidden && activeIndex >= 0) {
        event.preventDefault();
        visibleOptions[activeIndex].click();
      } else if (event.key === 'Escape' && !suggestions.hidden) {
        closeSuggestions();
        event.preventDefault();
      }
    });
    input.addEventListener('blur', function () {
      window.setTimeout(closeSuggestions, 120);
    });
  });
})();
