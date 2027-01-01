const recordUrl = document.getElementById('record-url');
const copyButton = document.getElementById('copy-record-link');
const copyStatus = document.getElementById('copy-status');
const copyLabel = copyButton.textContent;
let resetCopyLabel;

copyButton.hidden = false;
copyButton.addEventListener('click', async () => {
  clearTimeout(resetCopyLabel);
  copyStatus.textContent = '';
  try {
    await navigator.clipboard.writeText(recordUrl.value);
    copyButton.textContent = 'Copied';
    resetCopyLabel = setTimeout(() => {
      copyButton.textContent = copyLabel;
    }, 2000);
  } catch {
    copyButton.textContent = copyLabel;
    recordUrl.focus();
    recordUrl.select();
    copyStatus.textContent = 'Link selected. Copy it using your browser.';
  }
});
