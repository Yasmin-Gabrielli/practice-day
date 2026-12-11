'use strict';

// Sugestões em tempo real na barra de pesquisa global (combobox acessível)
(function initGlobalSearchSuggestions() {
    const form = document.querySelector('.global-search');
    if (!form) return;

    const input = form.querySelector('#global-search-input');
    const endpoint = form.dataset.suggestUrl;
    if (!input || !endpoint) return;

    const listbox = document.createElement('div');
    listbox.id = 'global-search-suggestions';
    listbox.className = 'global-search-suggestions';
    listbox.setAttribute('role', 'listbox');
    listbox.setAttribute('aria-label', input.getAttribute('placeholder') || 'Sugestões de pesquisa');
    listbox.hidden = true;
    form.appendChild(listbox);

    const status = document.createElement('span');
    status.className = 'visually-hidden';
    status.setAttribute('role', 'status');
    status.setAttribute('aria-live', 'polite');
    form.appendChild(status);

    input.setAttribute('role', 'combobox');
    input.setAttribute('aria-autocomplete', 'list');
    input.setAttribute('aria-haspopup', 'listbox');
    input.setAttribute('aria-expanded', 'false');
    input.setAttribute('aria-controls', listbox.id);

    let options = [];
    let activeIndex = -1;
    let debounceTimer = null;
    let controller = null;
    let renderedQuery = '';

    function setExpanded(open) {
        listbox.hidden = !open;
        input.setAttribute('aria-expanded', open ? 'true' : 'false');
        if (!open) {
            setActive(-1);
        }
    }

    function setActive(index) {
        if (activeIndex >= 0 && options[activeIndex]) {
            options[activeIndex].classList.remove('is-active');
            options[activeIndex].setAttribute('aria-selected', 'false');
        }

        activeIndex = index;

        if (index >= 0 && options[index]) {
            options[index].classList.add('is-active');
            options[index].setAttribute('aria-selected', 'true');
            input.setAttribute('aria-activedescendant', options[index].id);
            options[index].scrollIntoView({ block: 'nearest' });
        } else {
            input.removeAttribute('aria-activedescendant');
        }
    }

    function clear() {
        options = [];
        activeIndex = -1;
        renderedQuery = '';
        listbox.innerHTML = '';
        setExpanded(false);
    }

    function buildOption(item, index) {
        const option = document.createElement('a');
        option.id = 'global-search-option-' + index;
        option.className = 'gs-option';
        option.href = item.url;
        option.setAttribute('role', 'option');
        option.setAttribute('aria-selected', 'false');
        option.tabIndex = -1;

        const icon = document.createElement('span');
        icon.className = 'gs-option-icon';
        icon.setAttribute('aria-hidden', 'true');
        if (item.color) {
            icon.style.color = item.color;
        }
        const glyph = document.createElement('i');
        glyph.className = 'bi bi-' + (item.icon || 'search');
        icon.appendChild(glyph);

        const body = document.createElement('span');
        body.className = 'gs-option-body';

        const title = document.createElement('span');
        title.className = 'gs-option-title';
        title.textContent = item.label;
        body.appendChild(title);

        if (item.meta) {
            const meta = document.createElement('span');
            meta.className = 'gs-option-meta';
            meta.textContent = item.meta;
            body.appendChild(meta);
        }

        option.appendChild(icon);
        option.appendChild(body);

        option.addEventListener('mousedown', (event) => event.preventDefault());
        option.addEventListener('mouseenter', () => setActive(index));
        option.addEventListener('click', () => {
            clear();
        });

        return option;
    }

    function render(data, query) {
        clear();

        if (!data || !Array.isArray(data.groups) || data.groups.length === 0) {
            const empty = document.createElement('div');
            empty.className = 'gs-empty';
            empty.textContent = 'Nenhum resultado para "' + query + '".';
            listbox.appendChild(empty);
            renderedQuery = query;
            setExpanded(true);
            status.textContent = 'Nenhum resultado encontrado.';
            return;
        }

        let index = 0;
        data.groups.forEach((group) => {
            if (!Array.isArray(group.items) || group.items.length === 0) return;

            const section = document.createElement('div');
            section.className = 'gs-group';
            section.setAttribute('role', 'group');
            section.setAttribute('aria-label', group.label);

            const label = document.createElement('div');
            label.className = 'gs-group-label';
            label.setAttribute('aria-hidden', 'true');
            label.textContent = group.label;
            section.appendChild(label);

            group.items.forEach((item) => {
                if (!item || !item.url) return;
                const option = buildOption(item, index);
                section.appendChild(option);
                options.push(option);
                index += 1;
            });

            listbox.appendChild(section);
        });

        if (typeof data.total === 'number' && data.total > 0 && data.moreUrl) {
            const more = document.createElement('a');
            more.id = 'global-search-option-' + index;
            more.className = 'gs-more';
            more.href = data.moreUrl;
            more.textContent = 'Ver todos os ' + data.total + ' resultados';
            more.setAttribute('role', 'option');
            more.setAttribute('aria-selected', 'false');
            more.tabIndex = -1;
            more.addEventListener('mousedown', (event) => event.preventDefault());
            more.addEventListener('mouseenter', () => setActive(index));
            more.addEventListener('click', () => clear());
            listbox.appendChild(more);
            options.push(more);
            index += 1;
        }

        renderedQuery = query;
        setExpanded(options.length > 0);
        status.textContent = data.total > 0
            ? data.total + ' resultado(s) encontrado(s).'
            : 'Nenhum resultado encontrado.';
    }

    function request(term) {
        if (controller) controller.abort();
        controller = typeof AbortController !== 'undefined' ? new AbortController() : null;

        const separator = endpoint.indexOf('?') === -1 ? '?' : '&';
        fetch(endpoint + separator + 'q=' + encodeURIComponent(term), {
            credentials: 'same-origin',
            headers: { Accept: 'application/json' },
            signal: controller ? controller.signal : undefined
        })
            .then((response) => (response.ok ? response.json() : null))
            .then((data) => {
                if (!data || input.value.trim() !== term) return;
                render(data, term);
            })
            .catch(() => {});
    }

    input.addEventListener('input', () => {
        const term = input.value.trim();
        window.clearTimeout(debounceTimer);

        if (term === '') {
            if (controller) controller.abort();
            clear();
            status.textContent = '';
            return;
        }

        debounceTimer = window.setTimeout(() => request(term), 220);
    });

    input.addEventListener('focus', () => {
        const term = input.value.trim();
        if (term !== '' && options.length > 0 && renderedQuery === term) {
            setExpanded(true);
        }
    });

    input.addEventListener('keydown', (event) => {
        if (event.key === 'ArrowDown') {
            event.preventDefault();
            const term = input.value.trim();
            if (listbox.hidden && term !== '' && renderedQuery !== term) {
                request(term);
                return;
            }
            if (options.length === 0) return;
            if (listbox.hidden) {
                setExpanded(true);
                setActive(0);
            } else {
                setActive(activeIndex + 1 >= options.length ? 0 : activeIndex + 1);
            }
        } else if (event.key === 'ArrowUp') {
            if (options.length === 0) return;
            event.preventDefault();
            if (listbox.hidden) {
                setExpanded(true);
                setActive(options.length - 1);
            } else {
                setActive(activeIndex - 1 < 0 ? options.length - 1 : activeIndex - 1);
            }
        } else if (event.key === 'Enter') {
            if (!listbox.hidden && activeIndex >= 0 && options[activeIndex]) {
                event.preventDefault();
                window.location.href = options[activeIndex].href;
            }
        } else if (event.key === 'Escape') {
            if (!listbox.hidden) {
                event.preventDefault();
                setExpanded(false);
                input.focus();
            }
        } else if (event.key === 'Tab') {
            setExpanded(false);
        }
    });

    form.addEventListener('submit', () => {
        setExpanded(false);
    });

    document.addEventListener('click', (event) => {
        if (!form.contains(event.target)) {
            setExpanded(false);
        }
    });
})();
