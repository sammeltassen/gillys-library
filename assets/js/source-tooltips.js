// CSS handles visibility without scripting. Keep the text beside the link
// and within the reading column, including when a citation wraps.
(() => {
  const references = document.querySelectorAll('.source-reference, .ai-reference, .translation-review');
  if (!references.length) return;

  function position(reference) {
    const tip = reference.lastElementChild;
    if (!tip.offsetParent) return;
    const column = tip.offsetParent.getBoundingClientRect();
    const link = reference.firstElementChild.getBoundingClientRect();
    const left = link.left - column.left + (link.width - tip.offsetWidth) / 2;
    const below = window.innerHeight - link.bottom;
    const above = below < tip.offsetHeight && link.top > below;
    tip.style.left = Math.max(0, Math.min(left, column.width - tip.offsetWidth)) + 'px';
    tip.style.top = (above ? link.top - tip.offsetHeight : link.bottom) - column.top + 'px';
  }

  for (const reference of references) {
    let timer;
    const show = () => {
      clearTimeout(timer);
      reference.classList.remove('leaving');
      reference.classList.remove('dismissed');
      position(reference);
    };
    reference.addEventListener('mouseenter', show);
    // Keep a wrapped reference open while the pointer crosses the line spacing.
    reference.addEventListener('mouseleave', () => {
      reference.classList.add('leaving');
      timer = setTimeout(() => reference.classList.remove('leaving'), 250);
    });
    reference.addEventListener('focusin', show);
  }
  const active = () => document.querySelectorAll(':is(.source-reference, .ai-reference, .translation-review):is(:hover, :focus-within, .leaving)');
  window.addEventListener('resize', () => active().forEach(position));
  document.addEventListener('keydown', event => {
    if (event.key === 'Escape') active().forEach(ref => ref.classList.add('dismissed'));
  });
})();
