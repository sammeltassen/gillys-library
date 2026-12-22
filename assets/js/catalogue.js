(() => {
  const catalogue = document.querySelector('#catalogue');
  const layout = catalogue.querySelector('.catalogue-layout');
  const form = document.querySelector('#catalogue-controls');
  const list = document.querySelector('#catalogue-list');
  const query = document.querySelector('#catalogue-query');
  const fullPlaceholder = query.placeholder;
  const sort = document.querySelector('#catalogue-sort');
  const relevance = sort.querySelector('option[value="relevance"]');
  const direction = document.querySelector('#sort-direction');
  const count = document.querySelector('#result-count');
  const loading = document.querySelector('#catalogue-loading');
  const reset = document.querySelector('#catalogue-reset');
  const panel = document.querySelector('#filter-panel');
  const compact = window.matchMedia('(max-width: 48rem)');

  const facets = [...panel.querySelectorAll('.facet')].map(section => ({
    section,
    initiallyOpen: section.open,
    name: section.querySelector('input').name,
    mode: section.querySelector('.facet-match'),
    selection: section.querySelector('.selection-count'),
    container: section.querySelector('.facet-options'),
    options: [...section.querySelectorAll('input')].map(input => ({
      input,
      label: input.parentElement,
      text: input.parentElement.querySelector('span').textContent,
      count: input.parentElement.querySelector('[data-count]')
    }))
  }));
  const collator = new Intl.Collator(undefined, { sensitivity: 'base', numeric: true });
  const normalize = value => value.normalize('NFKD').replace(/\p{M}/gu, '').replace(/ſ/g, 's').toLowerCase();
  const field = (element, name) => element.querySelector('.' + name)?.textContent.trim() || '';
  const records = [...list.children].map(element => ({
    id: element.id, element, facets: new Set(element.dataset.facets.trim().split(/\s+/)),
    index: Number(element.dataset.index), format: element.dataset.format,
    canvas: Number(element.dataset.canvas ?? Infinity), y: Number(element.dataset.y ?? 0),
    title: field(element, 'listing-title'), author: field(element, 'author')
  }));
  let engine;
  function search(term) {
    if (!engine) {
      engine = new MiniSearch({
        fields: ['id', 'title', 'bibliography', 'transcription', 'author', 'imprint', 'lot', 'shelfmark', 'description'],
        processTerm: normalize,
        searchOptions: { boost: { id: 8, shelfmark: 6, title: 4, author: 4, bibliography: 3 }, prefix: true, combineWith: 'AND' }
      });
      engine.addAll(records.map(record => ({
        id: record.id, title: record.title, author: record.author,
        bibliography: field(record.element, 'title'), transcription: field(record.element, 'transcription'),
        imprint: field(record.element, 'publisher'), lot: field(record.element, 'lot'),
        shelfmark: field(record.element, 'udk'), description: field(record.element, 'description')
      })));
    }
    return new Map(engine.search(term).map(hit => [hit.id, hit.score]));
  }

  let descending = false;
  let sortBeforeSearch = null;
  const defaultSort = term => term ? 'relevance' : 'index';

  // Switch only when entering or leaving a search, so manual choices survive edits.
  function updateSearchSort(term) {
    relevance.disabled = !term;
    if (term && !sortBeforeSearch) {
      sortBeforeSearch = { order: sort.value, descending };
      sort.value = 'relevance';
      descending = false;
    } else if (!term && sortBeforeSearch) {
      sort.value = sortBeforeSearch.order;
      descending = sortBeforeSearch.descending;
      sortBeforeSearch = null;
    }
  }

  // Keep shared searches from before the sidebar groups were merged usable.
  const formerGroups = {
    'listed-in': 'inventories', holdings: 'inventories',
    iiif: 'digital-editions',
    identification: 'research', '1801-titles': 'research', '1801-description': 'research'
  };
  function restore() {
    const params = new URLSearchParams(location.search);
    for (const [oldName, name] of Object.entries(formerGroups)) {
      if (!params.has(oldName)) continue;
      if (params.has(name)) params.set(name + '-match', 'all');
      for (const value of params.getAll(oldName)) {
        params.append(name, value === 'manifest' || value === 'image-only' ? 'iiif' : value);
      }
    }
    query.value = params.get('q') || '';
    for (const { section, name, mode, options } of facets) {
      const values = params.getAll(name);
      mode.value = params.get(mode.name) === 'all' ? 'all' : 'any';
      for (const { input } of options) {
        input.checked = values.includes(input.value);
        if (input.checked) section.open = true;
      }
    }
    const term = query.value.trim();
    const order = params.get('sort');
    const valid = [...sort.options].some(option => option.value === order && (term || option !== relevance));
    sort.value = valid ? order : defaultSort(term);
    descending = params.get('direction') === 'desc';
    sortBeforeSearch = term ? (history.state?.sortBeforeSearch ?? { order: 'index', descending: false }) : null;
  }
  function saveState(term) {
    const url = new URL(location.href);
    for (const name of ['q', 'sort', 'direction', 'digital-access-evidence', 'digital-access-evidence-match', ...Object.keys(formerGroups)]) {
      url.searchParams.delete(name);
    }
    if (term) url.searchParams.set('q', term);
    for (const { name, mode, options } of facets) {
      url.searchParams.delete(name);
      for (const { input } of options) {
        if (input.checked) url.searchParams.append(name, input.value);
      }
      url.searchParams.delete(mode.name);
      if (mode.value === 'all') url.searchParams.set(mode.name, 'all');
    }
    if (sort.value !== defaultSort(term)) url.searchParams.set('sort', sort.value);
    if (descending) url.searchParams.set('direction', 'desc');
    if (url.href !== location.href) history.replaceState({ sortBeforeSearch }, '', url);
  }

  // The static list is already in bibliography order. Filtering only changes visibility.
  let previousOrder = 'index/false/';
  function orderRecords(term, matches) {
    const order = sort.value;
    const key = order + '/' + descending + '/' + (order === 'relevance' ? term : '');
    if (key === previousOrder) return;
    previousOrder = key;
    const ordered = [...records].sort((a, b) => {
      let difference;
      if (order === 'lot') difference = a.canvas === b.canvas ? a.y - b.y : a.canvas - b.canvas;
      else if (order === 'relevance') difference = (matches?.get(b.id) || 0) - (matches?.get(a.id) || 0);
      else if (order === 'index') difference = a.index - b.index;
      else difference = collator.compare(a[order], b[order]);
      return (descending ? -1 : 1) * (difference || a.index - b.index);
    });
    const fragment = document.createDocumentFragment();
    for (const record of ordered) fragment.append(record.element);
    list.append(fragment);
  }

  function updateOptions(totals) {
    const focused = document.activeElement;
    for (const { name, options, container } of facets) {
      for (const option of options) {
        const value = option.input.value;
        option.total = (totals.get('')?.get(value) || 0) + (totals.get(name)?.get(value) || 0);
        option.count.textContent = String(option.total);
      }
      const sorted = [...options].sort((a, b) => b.total - a.total || collator.compare(a.text, b.text));
      sorted.forEach(({ label }, index) => {
        const current = container.children[index];
        if (label !== current) container.insertBefore(label, current);
      });
    }
    if (panel.contains(focused) && document.activeElement !== focused) focused.focus({ preventScroll: true });
  }

  function update(save) {
    const term = query.value.trim();
    updateSearchSort(term);
    const matches = term ? search(term) : null;
    const groups = [];
    let selectedCount = 0;
    for (const { name, mode, selection, options } of facets) {
      const selected = options.filter(option => option.input.checked).map(option => option.input.value);
      mode.hidden = selected.length < 2;
      if (mode.hidden) mode.value = 'any';
      if (selected.length) groups.push({ name, selected, all: mode.value === 'all' });
      selectedCount += selected.length;
      selection.textContent = selected.length ? '(' + selected.length + ')' : '';
    }
    panel.querySelector(':scope > summary .selection-count').textContent = selectedCount ? '(' + selectedCount + ')' : '';

    const totals = new Map();
    let visible = 0;
    for (const record of records) {
      const inSearch = !matches || matches.has(record.id);
      const failed = [];
      if (inSearch) {
        for (const group of groups) {
          const hasValue = value => record.facets.has(value);
          const matched = group.all ? group.selected.every(hasValue) : group.selected.some(hasValue);
          if (!matched) failed.push(group);
        }
        // Any-mode counts include alternatives. All-mode counts only include the current intersection.
        if (!failed.length || (failed.length === 1 && !failed[0].all)) {
          const bucket = failed[0]?.name || '';
          if (!totals.has(bucket)) totals.set(bucket, new Map());
          const counts = totals.get(bucket);
          for (const value of record.facets) counts.set(value, (counts.get(value) || 0) + 1);
        }
      }
      const hidden = !inSearch || failed.length > 0;
      if (!hidden) visible++;
      if (record.element.hidden !== hidden) record.element.hidden = hidden;
    }
    updateOptions(totals);
    orderRecords(term, matches);
    direction.textContent = sort.value === 'relevance' ? (descending ? 'Least relevant first' : 'Most relevant first') :
      (descending ? 'Descending ↓' : 'Ascending ↑');
    direction.setAttribute('aria-label', 'Sort direction: ' + direction.textContent);
    count.textContent = (term || selectedCount ? visible + ' of ' : '') + records.length + ' items';
    reset.hidden = !term && !selectedCount && sort.value === 'index' && !descending;
    if (save) {
      saveState(term);
      // Start a new result set below the sticky controls. Preserve history navigation.
      if (layout.getBoundingClientRect().top < 0) layout.scrollIntoView({ block: 'start' });
    }
  }

  let pendingFrame;
  function scheduleUpdate(save = true) {
    cancelAnimationFrame(pendingFrame);
    loading.hidden = false;
    list.setAttribute('aria-busy', 'true');
    // Give the browser a paint before searching or rearranging the list.
    pendingFrame = requestAnimationFrame(() => {
      pendingFrame = requestAnimationFrame(() => {
        try {
          update(save);
        } finally {
          list.setAttribute('aria-busy', 'false');
          loading.hidden = true;
        }
      });
    });
  }

  form.addEventListener('submit', event => event.preventDefault());
  query.addEventListener('input', () => scheduleUpdate());
  catalogue.addEventListener('change', event => {
    if (event.target.form === form && event.target !== query) scheduleUpdate();
  });
  direction.addEventListener('click', () => { descending = !descending; scheduleUpdate(); });
  form.addEventListener('reset', () => {
    sortBeforeSearch = null;
    descending = false;
    scheduleUpdate();
  });

  // Return to the fresh catalogue without reloading the full list.
  document.querySelector('.site-name').addEventListener('click', event => {
    if (event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
    event.preventDefault();
    const home = event.currentTarget.href;
    if (location.href !== home) history.pushState(null, '', home);
    // Restore the empty URL without a second scroll to the results toolbar.
    restoreFromHistory();
    for (const { section, initiallyOpen } of facets) section.open = initiallyOpen;
    panel.open = !compact.matches;
    panel.querySelector('.facet-groups').scrollTop = 0;
    for (const details of list.querySelectorAll('details[open]')) details.open = false;
    window.scrollTo(0, 0);
  });

  // Facets move as counts change. Restore by URL value even when the browser
  // reuses a cached page and clears controls marked autocomplete="off".
  function restoreFromHistory() {
    restore();
    scheduleUpdate(false);
  }
  window.addEventListener('popstate', restoreFromHistory);
  window.addEventListener('pageshow', event => {
    if (event.persisted) restoreFromHistory();
  });
  function adaptControls() {
    panel.open = !compact.matches;
    query.placeholder = compact.matches ? 'Search by title or author…' : fullPlaceholder;
  }
  compact.addEventListener('change', adaptControls);
  adaptControls();
  restore();
  update(false);
  list.setAttribute('aria-busy', 'false');
  loading.hidden = true;
  catalogue.querySelector('.catalogue-tools').inert = false;
})();
