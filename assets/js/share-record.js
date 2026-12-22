const recordUrl = document.getElementById('record-url');
const copyButton = document.getElementById('copy-record-link');
const copyStatus = document.getElementById('copy-status');

copyButton.hidden = false;
copyButton.addEventListener('click', async () => {
  try {
    await navigator.clipboard.writeText(recordUrl.value);
    copyStatus.textContent = 'Link copied.';
  } catch {
    recordUrl.focus();
    recordUrl.select();
    copyStatus.textContent = 'Link selected. Copy it using your browser.';
  }
});
