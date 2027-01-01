(() => {
  const catalogue = document.querySelector('#catalogue');
  const layout = catalogue.querySelector('.catalogue-layout');
  const form = document.querySelector('#catalogue-controls');
  const list = document.querySelector('#catalogue-list');
  const query = document.querySelector('#catalogue-query');
  const initialSort = 'lot';
  const sort = document.querySelector('#catalogue-sort');
  const relevance = sort.querySelector('option[value="relevance"]');
  const direction = document.querySelector('#sort-direction');
  const count = document.querySelector('#result-count');
  const loading = document.querySelector('#catalogue-loading');
  const reset = document.querySelector('#catalogue-reset');
  const selections = catalogue.querySelector('.selections');
  const panel = document.querySelector('#filter-panel');
  const facetGroups = panel.querySelector('.facet-groups');
  const authorship = JSON.parse(panel.querySelector('[data-authorship]').dataset.authorship);
  const providerAliases = JSON.parse(panel.querySelector('[data-name="provider"] .facet-options').dataset.aliases || '{}');
  const providerKey = value => providerAliases[value] ?? value;

  const collator = new Intl.Collator(undefined, { sensitivity: 'base', numeric: true });
  const normalize = value => value.normalize('NFKD').replace(/\p{M}/gu, '').replace(/ſ/g, 's').toLowerCase();
  // Keep the full bilingual text searchable without laying out 548 disclosure tables.
  const field = (element, name) => {
    const index = element.querySelector('.record-index')?.content;
    const source = index && !['listing-title', 'credit', 'lot'].includes(name) ? index : element;
    return [...source.querySelectorAll('.' + name)].map(cell => {
      if (name === 'credit') return cell.dataset.author || cell.textContent;
      if (!cell.querySelector('.translation, [data-search-rest]')) return cell.textContent;
      const copy = cell.cloneNode(true);
      for (const label of copy.querySelectorAll('.version-label, .read-more')) label.replaceWith(' ');
      for (const tip of copy.querySelectorAll('[role="tooltip"]')) tip.remove();
      for (const paragraph of copy.querySelectorAll('[data-search-rest]')) paragraph.append(' ', paragraph.dataset.searchRest);
      return copy.textContent;
    }).join(' ').trim();
  };
  const records = [...list.children].map(element => ({
    id: element.id, element, facets: new Set(element.dataset.facets.trim().split(/\s+/).map(providerKey)),
    analysis: JSON.parse(element.dataset.analysis),
    index: Number(element.dataset.index), format: element.dataset.format,
    canvas: Number(element.dataset.canvas ?? Infinity), y: Number(element.dataset.y ?? 0),
    title: field(element, 'listing-title'), author: field(element, 'credit') || field(element, 'author')
  }));
  const years = setupYears();
  const sections = [...panel.querySelectorAll('.facet')];
  const initiallyOpen = sections.filter(section => section.open);
  const facets = sections.filter(section => section.dataset.name !== 'year').map(section => {
    const name = section.dataset.name;
    const container = section.querySelector('.facet-options');
    const key = container.dataset.field;
    const variants = JSON.parse(container.dataset.variants || '{}');
    // Keep names, publication places and subjects with identical labels distinct.
    const token = value => key ? name + ':' + value : value;
    if (key) {
      const values = new Map();
      for (const record of records) {
        const entries = record.analysis[key];
        // A work first published anonymously can also have named contributors.
        const status = record.analysis.authorship;
        if (name === 'author' && status) {
          record.facets.add(token(status));
          values.set(status, authorship[status]);
        }
        if (!entries.length && container.dataset.missing) {
          record.facets.add(token('unknown'));
          values.set('unknown', container.dataset.missing);
        }
        for (const value of entries) {
          record.facets.add(token(value));
          values.set(value, value);
        }
      }
      // Languages have translated labels supplied by the template.
      for (const input of container.querySelectorAll('input')) {
        if (!values.has(input.value)) input.parentElement.remove();
      }
      if (!container.childElementCount) {
        for (const [value, caption] of values) {
          const label = document.createElement('label');
          const input = document.createElement('input');
          input.type = 'checkbox';
          input.setAttribute('form', form.id);
          input.name = name;
          input.value = value;
          const text = document.createElement('span');
          text.textContent = caption;
          const total = document.createElement('small');
          total.dataset.count = '';
          label.append(input, text, total);
          container.append(label);
        }
      }
    }
    const options = [...section.querySelectorAll('.facet-options input')].map(input => {
      const label = input.parentElement;
      const text = label.querySelector('span').textContent;
      const terms = [text, ...(variants[input.value] || [])].map(normalize);
      return { input, value: token(input.value), label, text, terms, count: label.querySelector('[data-count]') };
    });
    const finder = section.querySelector('.facet-search');
    function findOptions() {
      if (!finder) return;
      const term = normalize(finder.value.trim());
      for (const { input, label, terms } of options) {
        label.hidden = !input.checked && !terms.some(value => value.includes(term));
      }
    }
    finder?.addEventListener('input', findOptions);
    const lists = [...section.querySelectorAll('.facet-options')].map(list => ({
      list, choices: options.filter(option => option.label.parentElement === list)
    }));
    return { section, name, options, lists, finder, findOptions,
      mode: section.querySelector('.facet-match'), selection: section.querySelector('.selection-count') };
  });

  function setupYears() {
    const section = panel.querySelector('[data-name="year"]');
    const summary = section.querySelector('.selection-count');
    const range = section.querySelector('.year-filter');
    const undated = section.querySelector('input[value="undated"]');
    const slider = section.querySelector('.year-slider');
    const track = slider.querySelector('.year-track');
    const interval = track.querySelector('span');
    const numbers = [...section.querySelectorAll('input[type="number"]')];
    const handles = [...slider.querySelectorAll('input')];
    const dates = records.flatMap(record => record.analysis.year_ranges.flat());
    const min = Math.min(...dates);
    const max = Math.max(...dates);
    const span = max - min;
    for (const record of records) {
      record.year = record.analysis.year_ranges[0]?.[0];
      if (record.year == null) record.facets.add('undated');
    }

    let start = min, end = max;
    const active = () => undated.checked || start !== min || end !== max;
    const clamp = value => Math.max(min, Math.min(max, Math.round(value)));
    function render() {
      range.inert = undated.checked;
      for (const [i, year] of [start, end].entries()) {
        numbers[i].value = handles[i].value = year;
      }
      track.style.setProperty('--start', 100 * (start - min) / span + '%');
      track.style.setProperty('--end', 100 * (end - min) / span + '%');
      track.classList.toggle('full', !active());
      summary.textContent = undated.checked ? 'Undated' : active() ? (start === end ? start : start + '–' + end) : '';
    }
    undated.addEventListener('change', render);
    function move(i, value) {
      if (i === 0) start = Math.min(end, clamp(value));
      else end = Math.max(start, clamp(value));
      render();
    }
    for (const [i, input] of numbers.entries()) {
      const handle = handles[i];
      for (const control of [input, handle]) {
        control.min = min;
        control.max = max;
        control.defaultValue = i === 0 ? min : max;
      }
      input.addEventListener('keydown', event => {
        if (event.key === 'Enter') { event.preventDefault(); input.blur(); }
      });
      input.addEventListener('change', () => {
        move(i, input.value === '' ? Number(input.defaultValue) : input.valueAsNumber);
        scheduleUpdate();
      });
      // Native sliders provide keyboard and assistive technology controls.
      handle.addEventListener('input', () => move(i, handle.valueAsNumber));
      handle.addEventListener('change', () => scheduleUpdate());
    }

    // Capture on the whole track so the interval can be moved without resizing.
    // Commit once on release, keeping the catalogue still during a drag.
    let drag;
    slider.addEventListener('pointerdown', event => {
      if (event.button !== 0 || drag) return;
      const { width } = track.getBoundingClientRect();
      const { left: lo, right: hi } = interval.getBoundingClientRect();
      const x = event.clientX;
      const middle = active() && x > lo + 10 && x < hi - 10;
      const side = x < (lo + hi) / 2 ? 0 : 1;
      drag = { id: event.pointerId, x: event.clientX, start, end, width, middle, side };
      slider.setPointerCapture(event.pointerId);
      if (!middle) {
        handles[side].focus({ preventScroll: true });
        const distance = x - (side === 0 ? lo : hi);
        if (Math.abs(distance) > 10) {
          move(side, (side === 0 ? start : end) + distance / width * span);
          drag.start = start;
          drag.end = end;
        }
      }
    });
    slider.addEventListener('pointermove', event => {
      if (event.pointerId !== drag?.id) return;
      const delta = Math.round((event.clientX - drag.x) * span / drag.width);
      if (drag.middle) {
        const shift = Math.max(min - drag.start, Math.min(max - drag.end, delta));
        start = drag.start + shift;
        end = drag.end + shift;
        render();
      } else {
        move(drag.side, (drag.side === 0 ? drag.start : drag.end) + delta);
      }
    });
    slider.addEventListener('lostpointercapture', event => {
      if (event.pointerId !== drag?.id) return;
      drag = null;
      scheduleUpdate();
    });
    return {
      name: undated.name,
      count: section.querySelector('[data-count]'),
      active,
      label: () => summary.textContent,
      includes: record => undated.checked ? record.year == null :
        record.analysis.year_ranges.some(([a, b]) => a <= end && b >= start),
      restore(params) {
        // Older links listed undated works under Research.
        undated.checked = params.get(undated.name) === undated.value || params.getAll('research').includes(undated.value);
        const read = (key, fallback) => /^\d{4}$/.test(params.get(key)) ? clamp(Number(params.get(key))) : fallback;
        start = read('from', min);
        end = read('to', max);
        if (start > end) [start, end] = [end, start];
        if (active()) section.open = true;
        render();
      },
      save(params) {
        params.delete(undated.name);
        if (undated.checked) params.set(undated.name, undated.value);
        params.delete('from');
        params.delete('to');
        if (start > min) params.set('from', start);
        if (end < max) params.set('to', end);
      }
    };
  }
  let engine;
  function search(term) {
    if (!engine) {
      engine = new MiniSearch({
        fields: ['id', 'title', 'transcription', 'author', 'imprint', 'lot', 'shelfmark', 'description', 'copyNotes', 'subjects'],
        processTerm: normalize,
        searchOptions: { boost: { id: 8, shelfmark: 6, title: 4, author: 4, transcription: 3 }, prefix: true, combineWith: 'AND' }
      });
      const withHeadings = (text, headings) => [text, ...headings.filter(value => !text.includes(value))].join(' ');
      engine.addAll(records.map(record => ({
        id: record.id, subjects: record.analysis.subjects.join(' '),
        // Sort by the displayed heading, but match both the short and full titles.
        title: withHeadings(field(record.element, 'title'), [record.title]),
        author: withHeadings(record.author, [...record.analysis.contributors, authorship[record.analysis.authorship]].filter(Boolean)),
        transcription: field(record.element, 'transcription'),
        imprint: withHeadings(field(record.element, 'publisher'), record.analysis.publication_places),
        lot: [field(record.element, 'lot'), field(record.element, 'lot-original')].join(' '),
        shelfmark: record.element.dataset.shelfmark || '', description: field(record.element, 'description'),
        copyNotes: field(record.element, 'copy-field')
      })));
    }
    return new Map(engine.search(term).map(hit => [hit.id, hit.score]));
  }

  let descending = false;
  let sortBeforeSearch = null;
  const defaultSort = term => term ? 'relevance' : initialSort;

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
    identification: 'research', '1801-titles': 'research', '1801-description': 'research',
    'translation-reviews': 'research'
  };
  function restore() {
    const params = new URLSearchParams(location.search);
    for (const [oldName, name] of Object.entries(formerGroups)) {
      if (!params.has(oldName)) continue;
      if (oldName === 'translation-reviews') {
        if (!params.getAll(oldName).some(value => value === 'high' || value === 'normal')) continue;
        params.set(oldName, 'translator-notes');
      }
      if (params.has(name)) params.set(name + '-match', 'all');
      for (const value of params.getAll(oldName)) {
        params.append(name, value === 'manifest' || value === 'image-only' ? 'iiif' : value);
      }
    }
    query.value = params.get('q') || '';
    years.restore(params);
    for (const { section, name, mode, options, finder } of facets) {
      if (finder) finder.value = '';
      const values = name === 'provider' ? params.getAll(name).map(providerKey) : params.getAll(name);
      if (name === 'research' && values.includes('highlight')) values.push('surviving');
      mode.value = params.get(mode.name) === 'all' ? 'all' : 'any';
      for (const { input } of options) {
        // Older links may select a citation now grouped under another year.
        const accepted = input.dataset.citations?.split(' ') ?? [input.value];
        input.checked = accepted.some(value => values.includes(value));
        if (input.checked) section.open = true;
      }
    }
    const term = query.value.trim();
    const order = params.get('sort');
    const valid = [...sort.options].some(option => option.value === order && (term || option !== relevance));
    sort.value = valid ? order : defaultSort(term);
    descending = params.get('direction') === 'desc';
    sortBeforeSearch = term ? (history.state?.sortBeforeSearch ?? { order: initialSort, descending: false }) : null;
  }
  function saveState(term) {
    const url = new URL(location.href);
    for (const name of ['q', 'sort', 'direction', 'digital-access-evidence', 'digital-access-evidence-match']) {
      url.searchParams.delete(name);
    }
    for (const name of Object.keys(formerGroups)) {
      url.searchParams.delete(name);
      url.searchParams.delete(name + '-match');
    }
    if (term) url.searchParams.set('q', term);
    years.save(url.searchParams);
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
      else if (order === 'year') {
        if (a.year == null || b.year == null) return a.year == null && b.year == null ? a.index - b.index : a.year == null ? 1 : -1;
        difference = a.year - b.year;
      }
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
    const totalFor = (name, value) => (totals.get('')?.get(value) || 0) + (totals.get(name)?.get(value) || 0);
    years.count.textContent = totalFor(years.name, 'undated');
    for (const { name, options, lists, findOptions } of facets) {
      for (const option of options) {
        option.total = totalFor(name, option.value);
        if (option.count.textContent !== String(option.total)) option.count.textContent = String(option.total);
      }
      for (const { list, choices } of lists) {
        choices.sort((a, b) => b.total - a.total || collator.compare(a.text, b.text));
        choices.forEach(({ label }, index) => {
          const current = list.children[index];
          if (label !== current) list.insertBefore(label, current);
        });
      }
      findOptions();
    }
    if (panel.contains(focused) && document.activeElement !== focused) focused.focus({ preventScroll: true });
  }

  function addSelection(name, label, clear) {
    const button = document.createElement('button');
    button.type = 'button';
    button.className = 'selection';
    button.textContent = label;
    button.setAttribute('aria-label', 'Remove ' + name + ' filter ' + label);
    button.addEventListener('click', () => {
      clear();
      scheduleUpdate();
      catalogue.querySelector('.toggle-filters').focus({ preventScroll: true });
    });
    selections.append(button);
  }

  function update(save) {
    const term = query.value.trim();
    updateSearchSort(term);
    const matches = term ? search(term) : null;
    const groups = [];
    selections.replaceChildren();
    for (const { name, mode, selection, options } of facets) {
      const selected = [];
      for (const { input, text, value } of options) {
        if (!input.checked) continue;
        selected.push(value);
        addSelection(name, text, () => { input.checked = false; });
      }
      mode.hidden = selected.length < 2;
      if (mode.hidden) mode.value = 'any';
      if (selected.length) groups.push({ name, selected, all: mode.value === 'all' });
      selection.textContent = selected.length ? '(' + selected.length + ')' : '';
    }
    if (years.active()) addSelection('year', years.label(), () => years.restore(new URLSearchParams()));
    const selectedCount = selections.childElementCount;
    selections.hidden = !selectedCount;
    catalogue.querySelector('.selection-count').textContent = selectedCount ? '(' + selectedCount + ')' : '';

    const totals = new Map();
    let visible = 0;
    for (const record of records) {
      const inSearch = !matches || matches.has(record.id);
      const failed = [];
      if (inSearch) {
        // Count undated alternatives even while a narrower date range is selected.
        if (years.active() && !years.includes(record)) failed.push(years);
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
    direction.title = direction.textContent;
    direction.textContent = descending ? '↓' : '↑';
    count.textContent = (term || selectedCount ? visible + ' of ' : '') + records.length + ' books';
    reset.hidden = !term && !selectedCount && sort.value === initialSort && !descending;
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
    if (event.target.form === form && event.target.matches('select, input[type="checkbox"]')) scheduleUpdate();
  });
  direction.addEventListener('click', () => { descending = !descending; scheduleUpdate(); });
  form.addEventListener('reset', () => {
    sortBeforeSearch = null;
    descending = false;
    years.restore(new URLSearchParams());
    scheduleUpdate();
  });

  // Return to the fresh catalogue without reloading the full list.
  document.querySelector('.site-name, .mast .home-link').addEventListener('click', event => {
    if (event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
    event.preventDefault();
    const home = event.currentTarget.href;
    if (location.href !== home) history.pushState(null, '', home);
    // Restore the empty URL without a second scroll to the results toolbar.
    restoreFromHistory();
    for (const section of sections) section.open = initiallyOpen.includes(section);
    facetGroups.scrollTop = 0;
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

  form.querySelector('.se-bar').hidden = false;
  restore();
  update(false);
  list.setAttribute('aria-busy', 'false');
  loading.hidden = true;
  catalogue.querySelector('.catalogue-tools').inert = false;
})();
