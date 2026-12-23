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

Each catalogue record has an editable `analysis` block for publication years and places, languages, subjects and contributors. See the [indexing notes](_documentation/catalogue-facets.md) for editorial decisions and [`_data/metadata.yml`](_data/metadata.yml) for English display labels and variant place names.

The [bibliography](_data/sources.yml) supplies the citations and abbreviation expansions on item pages. Use a Markdown link such as `[Kruft 1986](/sources/#kruft-1986)` to reference an entry. See the [linking notes and review log](_documentation/sources.md) before adding or changing matches.

The [English translation log](_documentation/translations.md) keeps AI translations, their review status and an editorial glossary in [`_data/translations/en/`](_data/translations/en/). The log explains how to add a translation and check whether it still matches the German source.

The [historical price sources](_data/price_sources.yaml) identify the scans used to check quotations from Heinsius and Rost. See the [review notes](_documentation/price-sources.md) and [verification log](_documentation/price-verification.csv) for the evidence and how to maintain the IIIF passages.

The [Schema.org field mapping](_documentation/catalogue-index-update.md#schemaorg-field-mapping) lists which fields appear in each item’s JSON-LD and which require the full catalogue JSON or CSV download.

## Technologies

Jekyll 4.4.1 and Liquid generate static HTML and Schema.org JSON-LD. Water.css and custom CSS style the site. MiniSearch powers client-side search, and Universal Viewer displays IIIF scans. Both are bundled in `assets/`, so no Node.js build is required. The catalogue and item pages remain readable without JavaScript.

## Publishing

Select **GitHub Actions** under **Settings → Pages → Build and deployment → Source**. The built-in branch build skips the custom plugins that generate item pages, downloads and the IIIF collection.

On pushes to `main`, the [Pages workflow](.github/workflows/pages.yml) builds the site and verifies the generated records and exports before publishing. You can also run it manually from the Actions tab.
