"""Restore missing, curated edition thumbnails from the page selections. Requires Pillow."""
import io
import json
import time
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import Request, urlopen

from PIL import Image

from cache_manifests import AGENT, atomic_write

DESTINATION = Path('assets/img/editions')


def restore_host(pages):
    for page in pages:
        destination = DESTINATION / Path(page['thumbnail']).name
        if destination.exists():
            continue
        try:
            request = Request(page['image'], headers={'User-Agent': AGENT})
            with urlopen(request, timeout=30) as response:
                with Image.open(io.BytesIO(response.read())) as source:
                    image = source.convert('RGB')
            image.thumbnail((420, 560))
            output = io.BytesIO()
            image.save(output, format='WEBP', quality=83, method=4)
            atomic_write(destination, output.getvalue())
        except (HTTPError, URLError, OSError, ValueError) as error:
            print(f"{destination}: {error}")
            if isinstance(error, HTTPError) and error.code in (403, 429, 503):
                break
        time.sleep(1)


if __name__ == '__main__':
    DESTINATION.mkdir(parents=True, exist_ok=True)
    selections = json.loads(Path('_data/edition_pages.json').read_text())
    hosts = defaultdict(list)
    for edition in selections.values():
        for role in ('start_page', 'plate'):
            page = edition.get(role, {})
            if page.get('thumbnail') and page.get('image'):
                hosts[urlsplit(page['image']).netloc].append(page)
    with ThreadPoolExecutor(max_workers=4) as pool:
        list(pool.map(restore_host, hosts.values()))
