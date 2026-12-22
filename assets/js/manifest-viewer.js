const viewerDialog = document.getElementById('manifest-viewer');
const viewerLinks = 'a.manifest[data-viewer]';

// Keep the HTML fallback without JS and allow opening the viewer in a new tab.
for (const link of document.querySelectorAll(viewerLinks)) {
  // Keep the repository page or saved clipping accessible if a IIIF server fails.
  link.dataset.source ||= link.href;
  link.href = link.dataset.viewer;
  if (viewerDialog?.showModal) link.setAttribute('aria-haspopup', 'dialog');
  const action = link.querySelector('.viewer-action');
  if (action) action.textContent = 'Open in viewer';
}

if (viewerDialog?.showModal) {
  document.querySelector('main').addEventListener('click', event => {
    const link = event.target.closest(viewerLinks);
    if (!link || event.defaultPrevented || event.button !== 0 ||
        event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;

    event.preventDefault();
    const source = viewerDialog.querySelector('#viewer-source');
    source.href = link.dataset.source;
    source.textContent = source.origin === location.origin ? 'View saved image' : 'Open at source';
    const frame = document.createElement('iframe');
    frame.title = 'Universal Viewer';
    frame.allowFullscreen = true;
    frame.src = link.href;
    // Escape inside an iframe doesn't reach the parent dialog. Give the
    // viewer's own overlays and fullscreen mode first use of the key.
    frame.addEventListener('load', () => {
      frame.contentDocument?.addEventListener('keydown', event => {
        if (event.key !== 'Escape' || event.defaultPrevented || document.fullscreenElement) return;
        if (!frame.contentDocument.querySelector('.overlays')?.offsetHeight) viewerDialog.close();
      }, true);
    });
    viewerDialog.append(frame);
    viewerDialog.showModal();
    viewerDialog.addEventListener('close', () => frame.remove(), { once: true });
  });

  viewerDialog.addEventListener('click', event => {
    if (event.target === viewerDialog || event.target.closest('button')) viewerDialog.close();
  });
}
