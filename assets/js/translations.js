// CSS handles the switch. Sync open catalogue entries and remember a reader's choice.
(() => {
  const groups = document.querySelectorAll('.translation-options');
  if (!groups.length) return;

  const key = 'gilly-bibliography-language';
  const modes = ['en', 'de', 'both'];
  const share = document.querySelector('#record-url');
  const permalink = share?.value;
  const previews = document.querySelectorAll('.description .read-more');
  function show(mode) {
    for (const group of groups) {
      group.querySelector('input[value="' + mode + '"]').checked = true;
    }
    for (const link of previews) link.search = '?lang=' + mode;
    if (share) {
      const url = new URL(permalink);
      if (mode !== 'en' || new URLSearchParams(location.search).has('lang')) url.searchParams.set('lang', mode);
      share.value = url.href;
    }
  }

  function restore() {
    const requested = new URLSearchParams(location.search).get('lang');
    let saved;
    try { saved = localStorage.getItem(key); } catch { /* Storage is optional. */ }
    const mode = [requested, saved, 'en'].find(value => modes.includes(value));
    const target = document.getElementById(location.hash.slice(1));
    // Preserve old links to German notes and direct links to English notes.
    const version = target?.closest('.translation, .original');
    show(version && mode !== 'both' ? version.lang : mode);
  }

  for (const group of groups) {
    group.addEventListener('change', event => {
      const mode = event.target.value;
      const url = new URL(location.href);
      url.searchParams.set('lang', mode);
      if (/^#fn(ref)?:/.test(url.hash)) url.hash = '';
      history.replaceState(history.state, '', url);
      try { localStorage.setItem(key, mode); } catch { /* Private browsing. */ }
      show(mode);
    });
  }
  restore();
  window.addEventListener('pageshow', restore);
  window.addEventListener('popstate', restore);
})();
