(function () {
  const linesWrap = document.getElementById('saleLines');
  const template = document.getElementById('saleLineTemplate');
  const addBtn = document.getElementById('addLineBtn');
  let suggestionCounter = 0;

  function money(n) {
    return '₱' + (Number(n) || 0).toFixed(2);
  }

  function getFactors(option) {
    return option?.dataset?.unitFactors ? JSON.parse(option.dataset.unitFactors) : {};
  }

  function configureUnitSelect(line, preferredUnit) {
    const productSelect = line.querySelector('.product-select');
    const unitSelect = line.querySelector('.unit-select');
    const selectedProduct = productSelect?.selectedOptions?.[0];
    if (!unitSelect) return false;

    const factors = getFactors(selectedProduct);
    const units = Object.keys(factors);
    unitSelect.replaceChildren();
    units.forEach(function (unit) {
      const option = document.createElement('option');
      option.value = unit;
      option.textContent = unit;
      unitSelect.appendChild(option);
    });

    if (!selectedProduct?.value || units.length === 0) {
      unitSelect.disabled = true;
      return false;
    }

    unitSelect.disabled = false;
    const baseUnit = selectedProduct.dataset.baseUnit;
    unitSelect.value = units.includes(preferredUnit) ? preferredUnit : baseUnit;
    return units.includes(preferredUnit);
  }

  function recalc() {
    let subtotal = 0;
    const requirements = new Map();
    const lineData = [];

    document.querySelectorAll('.sale-line').forEach(function (line) {
      const productSelect = line.querySelector('.product-select');
      const quantityInput = line.querySelector('.qty-input');
      const unitSelect = line.querySelector('.unit-select');
      const option = productSelect?.selectedOptions?.[0];
      const quantity = Number(quantityInput?.value || 0);
      const factors = getFactors(option);
      const factor = Number(factors[unitSelect?.value] || 0);
      const productId = productSelect?.value || '';
      const stock = Number(option?.dataset?.stock || 0);
      const baseUnit = option?.dataset?.baseUnit || '';

      if (quantity > 0 && productId && factor > 0) {
        const stockQuantity = Math.round(quantity * factor * 1000) / 1000;
        requirements.set(productId, (requirements.get(productId) || 0) + stockQuantity);
        const unitPrice = Math.round(Number(option.dataset.price || 0) * factor * 100) / 100;
        subtotal += Math.round(unitPrice * quantity * 100) / 100;
      }

      lineData.push({ quantityInput, productId, quantity, stock, baseUnit, factor });
    });

    lineData.forEach(function (item) {
      if (!item.quantityInput) return;
      const requested = requirements.get(item.productId) || 0;
      if (item.quantity > 0 && item.productId && item.factor <= 0) {
        item.quantityInput.setCustomValidity('Select a valid unit.');
      } else if (item.productId && requested > item.stock + 0.0001) {
        item.quantityInput.setCustomValidity('Quantity exceeds available stock (' + item.stock + ' ' + item.baseUnit + ').');
      } else {
        item.quantityInput.setCustomValidity('');
      }
    });

    const amountPaid = Number(document.getElementById('amountPaid')?.value || 0);
    const change = Math.max(0, amountPaid - subtotal);
    const set = (id, value) => {
      const element = document.getElementById(id);
      if (element) element.textContent = money(value);
    };
    set('subtotalDisplay', subtotal);
    set('totalDisplay', subtotal);
    set('changeDisplay', change);
  }

  function bindLine(line) {
    const productSelect = line.querySelector('.product-select');
    const productSearch = line.querySelector('.product-search');
    const suggestions = line.querySelector('.product-suggestions');
    const unitSelect = line.querySelector('.unit-select');
    const quantityInput = line.querySelector('.qty-input');
    const productOptions = Array.from(productSelect.options).filter(function (option) {
      return option.value !== '';
    }).map(function (option) {
      return option.cloneNode(true);
    });
    const suggestionsId = 'product-suggestions-' + (++suggestionCounter);
    let activeSuggestion = -1;

    suggestions.id = suggestionsId;
    productSearch.setAttribute('role', 'combobox');
    productSearch.setAttribute('aria-autocomplete', 'list');
    productSearch.setAttribute('aria-controls', suggestionsId);
    productSearch.setAttribute('aria-expanded', 'false');

    function setSuggestionsOpen(open) {
      suggestions.hidden = !open;
      productSearch.setAttribute('aria-expanded', open ? 'true' : 'false');
      if (!open) {
        productSearch.removeAttribute('aria-activedescendant');
        activeSuggestion = -1;
      }
    }

    function suggestionButtons() {
      return Array.from(suggestions.querySelectorAll('.product-suggestion'));
    }

    function setActiveSuggestion(index) {
      const buttons = suggestionButtons();
      if (!buttons.length) return;
      activeSuggestion = Math.max(0, Math.min(index, buttons.length - 1));
      buttons.forEach(function (button, buttonIndex) {
        const isActive = buttonIndex === activeSuggestion;
        button.setAttribute('aria-selected', isActive ? 'true' : 'false');
        button.classList.toggle('active', isActive);
      });
      productSearch.setAttribute('aria-activedescendant', buttons[activeSuggestion].id);
      buttons[activeSuggestion].scrollIntoView({ block: 'nearest' });
    }

    function selectProduct(productId) {
      const selectedProduct = productOptions.find(function (option) {
        return option.value === productId;
      });
      if (!selectedProduct) return;

      productSelect.value = productId;
      productSearch.value = selectedProduct.textContent.trim();
      productSearch.setCustomValidity('');
      setSuggestionsOpen(false);
      configureUnitSelect(line, '');
      recalc();
    }

    function renderSuggestions() {
      const query = productSearch.value.trim().toLocaleLowerCase();
      const matchingProducts = productOptions.filter(function (option) {
        return option.textContent.toLocaleLowerCase().includes(query);
      });
      suggestions.replaceChildren();
      activeSuggestion = -1;

      if (!matchingProducts.length) {
        const emptyMessage = document.createElement('div');
        emptyMessage.className = 'list-group-item text-muted';
        emptyMessage.setAttribute('role', 'option');
        emptyMessage.setAttribute('aria-disabled', 'true');
        emptyMessage.textContent = 'No matching products.';
        suggestions.appendChild(emptyMessage);
        setSuggestionsOpen(true);
        return;
      }

      matchingProducts.forEach(function (option, index) {
        const suggestion = document.createElement('button');
        suggestion.type = 'button';
        suggestion.className = 'list-group-item list-group-item-action product-suggestion';
        suggestion.id = suggestionsId + '-option-' + index;
        suggestion.setAttribute('role', 'option');
        suggestion.setAttribute('aria-selected', 'false');
        suggestion.tabIndex = -1;
        suggestion.textContent = option.textContent.trim();
        suggestion.addEventListener('mousedown', function (event) {
          event.preventDefault();
        });
        suggestion.addEventListener('click', function () {
          selectProduct(option.value);
        });
        suggestions.appendChild(suggestion);
      });
      setSuggestionsOpen(true);
    }

    const initialUnit = line.dataset.initialUnit || '';
    const initialStockQuantity = Number(line.dataset.initialStockQuantity);
    const initialUnitAvailable = configureUnitSelect(line, initialUnit);
    const initialProduct = productSelect.selectedOptions[0];
    if (initialProduct?.value) {
      productSearch.value = initialProduct.textContent.trim();
    }
    productSearch.setCustomValidity(productSelect.value ? '' : 'Choose a product from the suggestions.');

    if (initialUnit && !initialUnitAvailable && Number.isFinite(initialStockQuantity) && initialStockQuantity > 0) {
      quantityInput.value = String(initialStockQuantity);
    }
    delete line.dataset.initialUnit;
    delete line.dataset.initialStockQuantity;

    productSearch.addEventListener('focus', renderSuggestions);
    productSearch.addEventListener('input', function () {
      if (productSelect.value) {
        productSelect.value = '';
        configureUnitSelect(line, '');
      }
      productSearch.setCustomValidity(productSelect.value ? '' : 'Choose a product from the suggestions.');
      renderSuggestions();
      recalc();
    });
    productSearch.addEventListener('keydown', function (event) {
      if (event.key === 'ArrowDown') {
        if (suggestions.hidden) renderSuggestions();
        setActiveSuggestion(activeSuggestion + 1);
        event.preventDefault();
      } else if (event.key === 'ArrowUp') {
        if (suggestions.hidden) renderSuggestions();
        setActiveSuggestion(activeSuggestion < 0 ? 0 : activeSuggestion - 1);
        event.preventDefault();
      } else if (event.key === 'Enter' && !suggestions.hidden && activeSuggestion >= 0) {
        const activeButton = suggestionButtons()[activeSuggestion];
        if (activeButton) {
          event.preventDefault();
          activeButton.click();
        }
      } else if (event.key === 'Escape' && !suggestions.hidden) {
        setSuggestionsOpen(false);
        event.preventDefault();
      }
    });
    productSearch.addEventListener('blur', function () {
      window.setTimeout(function () {
        setSuggestionsOpen(false);
      }, 120);
    });
    unitSelect?.addEventListener('change', recalc);
    quantityInput?.addEventListener('input', recalc);
    line.querySelector('.remove-line')?.addEventListener('click', function () {
      if (document.querySelectorAll('.sale-line').length <= 1) return;
      line.remove();
      recalc();
    });
  }

  document.querySelectorAll('.sale-line').forEach(bindLine);
  addBtn?.addEventListener('click', function () {
    if (!template || !linesWrap) return;
    const node = template.content.cloneNode(true);
    const line = node.querySelector('.sale-line');
    linesWrap.appendChild(node);
    bindLine(line);
    recalc();
  });

  document.getElementById('amountPaid')?.addEventListener('input', recalc);
  recalc();
})();
