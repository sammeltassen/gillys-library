# Gilly’s Library

[Gilly’s Library](https://www.gillys-library.org/) reconstructs the book collection of Berlin architect Friedrich Gilly (1772–1800). It brings together the 1801 sale catalogue, research by Michael Bollé and María Ocón Fernández, and digitized editions from libraries around the world.

## Run locally

From the repository root, check that `ruby --version` reports Ruby 3.1 and `bundle --version` reports Bundler 2.x. Then install the dependencies and start Jekyll.

```sh
bundle install
bundle exec jekyll serve
```

Open [localhost:4000](http://localhost:4000/). Jekyll rebuilds the site as you edit. Restart the server after changing `_config.yml` or Ruby plugins.

To build the static site and verify the JSON-LD records, data downloads and IIIF collection, run

```sh
bundle exec jekyll build
bundle exec ruby scripts/check_item_json.rb
```

### Inline mathematics

Use inline LaTeX such as `$x$` or `$\frac{1}{2}$` in Markdown, footnotes and catalogue values. Use single quotes for formulas in YAML strings. The shared parser renders MathML at build time and leaves the original data intact. Builds with formulas need Node.js.

### Sammeltassen Editions preview

With `sammeltassen-editions` checked out beside this repository, run `bundle install` once in the theme directory. From this edition’s root, run

```sh
sh ../sammeltassen-editions/scripts/preview.sh serve
```

Open [the Porcelain preview](http://127.0.0.1:4187/). Restart after editing the sibling theme, config or plugins. The preview uses the same layouts and `assets/edition.css` as production. `_editions/config.yml` sets the local port and output directory `_site-editions/`. The preview leaves `Gemfile.lock` untouched.

Catalogue images link to the record. Where available, the title page and a plate come from the same copy. Each inventory identifier has a short title and a title language in `_data/catalogue_captions.yml`. The catalogue and item headings share these titles. The title sort uses the visible headings, and search matches both short and full titles. The optional credits and imprints apply only to cards. The “Full title” field and JSON-LD retain the bibliographic title. Search also uses the original bibliography, both languages and copy notes. Book previews, catalogue and price clippings, and IIIF source links open in the shared TIFY viewer. Clippings open on their original page and region. The Export panel lets readers copy the manifest or collection URL and open it in Theseus or Mirador. If a library blocks access to the manifest, the viewer shows a saved preview where available.

Item pages use the shared Contents sidebar for catalogue navigation, adjacent records in bibliography order, and links to the sections available for each record. Where translations are available, readers can choose English, German or both. Digital editions and sharing follow the record in the main column. The edition list groups scans by provider, keeping each institution’s portal beside its copies. “View here” opens a digitized volume. Thumbnail-only entries link to their provider. The viewer’s Export panel provides the manifest links. Grouping and the shorter volume labels affect display only.

About and Sources use the shared Contents sidebar. The former uses the existing Markdown headings and the latter keeps the repository links under Archival sources.

To verify a fresh preview without starting a server, run

```sh
sh ../sammeltassen-editions/scripts/preview.sh build
BUNDLE_GEMFILE=../sammeltassen-editions/Gemfile bundle exec ruby scripts/check_item_json.rb _site-editions
```

## Repository layout

| Path | Contents |
| --- | --- |
| [`index.md`](index.md), [`about.md`](about.md), [`_config.yml`](_config.yml) | Catalogue filters, project information and site settings |
| [`_data/`](_data/) | Catalogue records, digital editions, providers, scan targets and page selections |
| `_layouts/`, `_includes/`, `_plugins/` | Page templates, reusable components and Ruby generators |
| `assets/` | Stylesheets, JavaScript, viewer files, thumbnails and catalogue clippings |
| `annotations/`, `iiif/` | Templates for IIIF annotations and the collection |
| `scripts/` | Export checks and optional Python tools for caching manifests and thumbnails |
| [`_documentation/`](_documentation/), [`_archive/`](_archive/) | Research logs, maintenance notes and historical datasets |

Edit [`_data/index.yaml`](_data/index.yaml) and [`_data/digital.yaml`](_data/digital.yaml) to update the catalogue. The shared `pid` links each digital edition to its record. Jekyll generates item pages and exports in `_site/`.

### Choosing catalogue thumbnails

Both catalogues, item pages, related works and sharing metadata use the same opening scan. To choose a clearer or more colourful copy, add its inventory ID and exact manifest or reader URL to [the cover choices](_data/cover_choices.yml). Use a URL already listed for that record in [the digital editions](_data/digital.yaml) with a saved thumbnail in [the page selections](_data/edition_pages.json). This leaves the edition list, downloads and IIIF collection in their original order.

Without a reviewed choice, the site prefers verified IIIF scans, then other readers, then PDFs. Within each group it favours an opening with a distinct plate from the same copy. If only a plate survives, it can stand in for the opening. When a plate was scanned folded, use separate `start_page` and `plate` URLs from verified copies of the same record. The catalogue credits the second copy on the plate and keeps the opening scan for the record viewer. The optional plate field `rotation` gives the clockwise angle in degrees for the catalogue only. Restart Jekyll after changing plugins and run the checks above to catch stale choices.

### Catalogue data

Each catalogue record has an editable `analysis` block for publication years and places, languages, subjects and contributors. See the [indexing notes](_documentation/catalogue-facets.md) for editorial decisions and [`_data/metadata.yml`](_data/metadata.yml) for English display labels and variant place names.

The [bibliography](_data/sources.yml) supplies the citations and abbreviation expansions on item pages. Use a Markdown link such as `[Kruft 1986](/sources/#kruft-1986)` to reference an entry. See the [linking notes and review log](_documentation/sources.md) before adding or changing matches.

The [English translation log](_documentation/translations.md) keeps AI translations, their review status and an editorial glossary in [`_data/translations/en/`](_data/translations/en/). The log explains how to add a translation and check whether it still matches the German source.

The [historical price sources](_data/price_sources.yaml) identify the scans used to check quotations from Heinsius and Rost. See the [review notes](_documentation/price-sources.md) and [verification log](_documentation/price-verification.csv) for the evidence and how to maintain the IIIF passages.

The [Schema.org field mapping](_documentation/catalogue-index-update.md#schemaorg-field-mapping) lists which fields appear in each item’s JSON-LD and which require the full catalogue JSON or CSV download.

## Technologies

Jekyll 4.4.1 and Liquid generate static HTML and Schema.org JSON-LD. The Porcelain theme supplies the typography, navigation, Sources search and TIFY viewer. MiniSearch powers catalogue search. The catalogue and item pages remain readable without JavaScript.

A normal checkout and GitHub Pages both use the [shared theme](https://github.com/sammeltassen/sammeltassen-editions) at the Git revision in `Gemfile.lock`. After pushing changes to the theme’s `main`, run `bundle update sammeltassen-editions --conservative` here to adopt them. Run the build and checks above and commit the updated lockfile. Leave `vendor/` out of Git.

## Publishing

Select **GitHub Actions** under **Settings → Pages → Build and deployment → Source**. The built-in branch build skips the custom plugins that generate item pages, downloads and the IIIF collection.

On pushes to `main`, the [Pages workflow](.github/workflows/pages.yml) builds the site and verifies the generated records and exports before publishing. You can also run it manually from the Actions tab.
