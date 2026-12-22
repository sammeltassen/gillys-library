"""Cache original IIIF JSON responses. Run from the repository root with PyYAML."""
import argparse
import gzip
import hashlib
import json
import time
import tempfile
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import Request, urlopen

import yaml

CACHE = Path('_cache/iiif/manifests')
AGENT = "GillysLibrary/1.0 (+https://www.gillys-library.org/)"


def cache_path(url):
    return CACHE / (hashlib.sha256(url.encode()).hexdigest() + '.json.gz')


def atomic_write(target, data):
    with tempfile.NamedTemporaryFile(dir=target.parent, delete=False) as handle:
        handle.write(data)
    Path(handle.name).replace(target)


def fetch_host(urls):
    results = {}
    backoff = None
    next_request = 0
    for url in urls:
        target = cache_path(url)
        if target.exists():
            results[url] = target.name
            continue
        if backoff:
            results[url] = backoff
            continue
        # BnF permits five IIIF Presentation manifest requests per minute per IP.
        interval = 13 if urlsplit(url).hostname == 'openapi.bnf.fr' else 1
        time.sleep(max(0, next_request - time.monotonic()))
        next_request = time.monotonic() + interval
        try:
            request = Request(url, headers={'User-Agent': AGENT, 'Accept': 'application/json, application/ld+json'})
            with urlopen(request, timeout=40) as response:
                data = response.read()
            manifest = json.loads(data)
            if not any(manifest.get(field) for field in ('sequences', 'items', 'members', 'manifests', 'collections')):
                raise ValueError('no IIIF canvases or members')
            atomic_write(target, gzip.compress(data, compresslevel=5, mtime=0))
            results[url] = target.name
        except (HTTPError, URLError, OSError, ValueError) as error:
            results[url] = str(error)
            if isinstance(error, HTTPError) and error.code in (403, 429, 503):
                backoff = f'deferred after HTTP {error.code}'
    return results


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--retry-errors', action='store_true', help='Retry previously unavailable URLs.')
    args = parser.parse_args()
    CACHE.mkdir(parents=True, exist_ok=True)
    records = yaml.safe_load(Path('_data/digital.yaml').read_text())
    catalogues = yaml.safe_load(Path('_data/catalogues.yml').read_text())
    urls = [source['manifest'] for source in catalogues.values() if 'manifest' in source]
    for record in records:
        for link in record.get('links', []):
            if link['type'] not in ('iiif', 'iiif_collection'):
                continue
            # Keep cached alternate manifests without probing legacy endpoints.
            if link.get('role') != 'alternate' or cache_path(link['url']).exists():
                urls.append(link['url'])
    hosts = defaultdict(list)
    index_path = CACHE.parent / 'index.json'
    previous = json.loads(index_path.read_text()) if index_path.exists() else {}
    index = {}
    for url in dict.fromkeys(urls):
        if cache_path(url).exists():
            index[url] = cache_path(url).name
        elif url in previous and not previous[url].endswith('.json.gz') and not args.retry_errors:
            index[url] = previous[url]
        else:
            hosts[urlsplit(url).netloc].append(url)
    with ThreadPoolExecutor(max_workers=8) as pool:
        for host_results in pool.map(fetch_host, hosts.values()):
            index.update(host_results)
    atomic_write(index_path, (json.dumps(index, indent=2, sort_keys=True) + '\n').encode())
