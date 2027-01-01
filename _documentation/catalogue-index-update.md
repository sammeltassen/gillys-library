# Catalogue titles, scan targets and edition previews

13 December 2026 · Digital editions updated 22 December 2026 · 548 inventory records

The search field, filters and sort controls stay visible while scrolling through the catalogue. The desktop sidebar scrolls independently. On small screens the filters expand above the results. Changing the search, filters or sort order brings the beginning of the new results into view. A status indicator appears while the change is being applied.

The catalogue and item pages display the selected opening scan in its original colour. The [cover choices](../_data/cover_choices.yml) identify copies selected for colour, legibility and illustration. The [selector](../_plugins/item_covers.rb) prefers available IIIF previews over other readers and PDF pages. It takes both images on a two-image card from one digitization. A plate can stand alone if no edition has an opening preview. Records without either image keep their placeholder.

In the catalogue list, **Details** shows the bibliographic metadata, including the **1801 sale catalogue** transcription when available. The only images in the results are the main thumbnails, which use native lazy loading. The full item page contains the catalogue scans, later references and digital editions.

The [About page](../about.md) brings together the portrait, Barry Bergdoll’s illustrated introduction, historical catalogues, secondary literature, credits and seven IIIF annotation exports. Kramdown generates the table of contents from the section headings. It stays alongside the text on desktop and appears above it on mobile. The former `/introduction.html` link redirects to `/about/#introduction`.

The site describes the catalogue as a digital reconstruction. The **Catalogues and holdings** filter and item section retain the existing `inventories` query parameter and `#inventories` fragment. The About page keeps its `#library-catalogues` link. Barry Bergdoll’s published introduction retains his original terminology.

## Site settings

Edit [`_config.yml`](../_config.yml) to change the title, URL, language, website credit, repository link, portrait, description and keywords. The `catalogue_intro` and `iiif_summary` fields supply the text above the results and the summary in the IIIF collection. Item pages use the book’s own author, description and preview for their metadata. Restart `bundle exec jekyll serve` after changing the configuration so the local preview picks up the new values.

## Individual item pages

Each catalogue title opens a static page at `/items/<pid>/`. Opening **Details** in the results list reveals a **View item page** link. On the item page, **Catalogues and holdings** starts collapsed and the link beneath the title opens the section. **Digital editions** remains visible. Catalogue cross-references and IIIF annotations link directly to the individual pages. Earlier links of the form `/#<pid>` continue to reach the entry in the list.

On individual pages the main column contains the bibliography, description, footnotes and inventory passages. The narrower right column lists digital editions and offers a permanent link to copy. On small screens the columns stack, with links beneath the title to jump to each section.

The collapsed **Historical price references** section groups quotations with their [scan evidence and assessments](price-sources.md). The AI tag links to **Open data → How this project uses AI**. It marks the search index fields, readings that differ from the researchers’ transcription, price and catalogue assessments, and the matching and review of digital editions. Original quotations, bibliographic descriptions and repository images retain their own attribution.

Each item’s canonical URL matches its permanent link. Open Graph and Twitter cards use the displayed title and a short description drawn from the lot, author, imprint and research text. Where the research text is absent, the bibliographic title supplies the excerpt. Markdown footnotes stay in the page body. Dublin Core tags preserve the full bibliographic title, the creator when known, the record URL and the bibliographic source.

The thumbnail and sharing tags use the same image as the item page, with an absolute image URL and the repository credit in the alternative text. All 510 records with previews use opening scans. The remaining 38 omit image tags so the site portrait and blank covers are never identified as scans.

The **Digital editions** lists show each volume’s title page or other selected opening scan in colour. Clicking a thumbnail opens the IIIF viewer or the repository’s reader at the page shown. The edition homepage and provider homepage are separate links, and **Source links** contains the supplied manifests and other machine-readable records.

The bibliographic credit appears on the About page and in each record’s JSON-LD. Previous and next links at the foot of the page show the neighbouring titles in the bibliography order of the YAML `index` field. The sequence stops at the first and last records. The record position appears above the title.

During `bundle exec jekyll build` and `bundle exec jekyll serve`, [the item generator](../_plugins/item_pages.rb) reads `_data/index.yaml` and creates HTML and JSON-LD in memory for every record. Jekyll writes `index.html` and `record.json` to `_site/items/<pid>/`. Edit the YAML to add, change or remove records. Each record needs a unique `pid` and a numeric `index` for bibliography order. Restart a running Jekyll server after changing Ruby plugins.

The [Pages workflow](../.github/workflows/pages.yml) builds the site with Jekyll 4.4.1 on pushes to `main`, checks the generated records and exports, and publishes `_site`. Select **GitHub Actions** under **Settings → Pages → Build and deployment → Source** to enable it. GitHub’s built-in branch build uses safe mode, which skips local generators. [GitHub Pages publishing sources](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site)

## JSON-LD records and access without JavaScript

On 22 December 2026 all 548 item pages gained a **View record as JSON-LD** link under **Share this record** and an alternate link in the HTML head. For example, `/items/folio-43/record.json` lists both Heidelberg volumes. The [shared template](../_includes/item-data.html) and [serializer](../_plugins/item_json_ld.rb) also embed the same data in the HTML as an [inert JSON-LD data block](https://www.w3.org/TR/json-ld11/#embedding-json-ld-in-html-documents). No browser script or live repository request is needed to generate or read the record.

The [WebPage](https://schema.org/WebPage) describes the catalogue entry, including its persistent identifier, displayed title, bibliographic citation and thumbnail when available. Its `mainEntity` describes the [Book](https://schema.org/Book) using the bibliographic title. The five unidentified collections of prints use the broader `CreativeWork` type. Combined or uncertain author and editor statements remain in `creditText`. Only clear individual attributions receive a separate `author`. The imprint stays intact in `publication.name`. A single unambiguous year can also appear in `datePublished`. Footnotes remain in the HTML. The export omits their markers and definitions.

The 884 digital edition entries appear under `mentions`, each with its own repository and link. The host appears as `provider` and the institution supplying the copy as `contributor`, where known. This credit applies to the digital copy. The entries include the four preparatory drawings for Folio 105. A related edition’s publication date belongs to that edition. Each `mentions[].subjectOf[].url` points to a primary IIIF Presentation manifest.

### Schema.org field mapping

The table counts records with each property under `mainEntity` in the 548 generated `record.json` files. It excludes properties on the enclosing `WebPage` and on digital editions in `mentions`. For the complete bibliography and [editorial analysis](catalogue-facets.md), use the [catalogue JSON or CSV downloads](#open-data-downloads).

| Catalogue field | Schema.org property on `mainEntity` | Records |
| --- | --- | ---: |
| `title` | `name` | 548 |
| `original_title` when distinct, complete and correct | `alternateName` | 514 |
| `author` as credited | `creditText` | 535 |
| `author` interpreted as one person | `author.name` | 355 |
| `publisher` (full imprint) | `publication.name` | 542 |
| Single year extracted from the imprint | `datePublished` | 419 |
| `analysis.languages` (identified languages) | `inLanguage` | 538 |
| `analysis.subjects` | `keywords` | 548 |
| `description` | `description` | 534 |
| `extent` | `materialExtent` | 145 |
| `format` for numbered 1801 lots, or `udk`, or both | `identifier` | 537 |

**Fields without a separate JSON-LD mapping**

- **Contributors.** `analysis.contributors` groups authors, editors, translators and institutions for searching. The serializer uses the original credit to avoid assigning authorship to everyone in that list.
- **Places of publication.** The catalogue downloads include `analysis.publication_places`. The list can cover alternative editions, so JSON-LD keeps the full imprint in `publication.name` without asserting a location for the publication event.
- **Dates and indexing notes.** `analysis.year_ranges`, `analysis.note` and `analysis.note_source` stay in the catalogue downloads. For example, the year filter covers 1671–1677 for Folio 68 and 1765–1774 for Folio 76. Neither work has an exact `datePublished` in JSON-LD.
- **Language exceptions.** The serializer omits `zxx` (plates without text) and `und` (undetermined) from `inLanguage`. The ten records currently lacking this property are all classified as `zxx`.
- **Physical copies and provenance.** Binding, illustrations, orientation, ownership marks, annotations, copy status, variant shelfmarks and links to works bound together remain in the catalogue data. The UdK identifier includes a direct record URL and a shelfmark note where available, so readers can distinguish a related issue such as Octavo 26.
- **Research and historical evidence.** The downloads preserve research remarks, identification notes and uncertainty flags, catalogue references, historical price quotations and footnotes. An unverified identification affects the choice of `CreativeWork` as the type.

## Open data downloads

The **Open data** section on the About page links to the repository’s [source data](../_data/), including the [catalogue records](../_data/index.yaml) and [digital editions](../_data/digital.yaml). Both files use `pid` to identify the catalogue record. The section is available at `/about/#open-data` and the earlier `/about/#exports` link still works.

On each build, the [open data generator](../_plugins/open_data.rb) writes `/data/catalogue.json`, `/data/catalogue.csv`, `/data/digital-editions.json` and `/data/digital-editions.csv`. The JSON arrays preserve the fields, types and order of the YAML records, including Markdown footnotes. The UTF-8 CSV files have one row per record, with `pid` first and a column for every top-level field. Missing values are blank. Arrays and objects such as `links` and `price_references` are JSON within a single cell. Use a CSV reader that supports quoted line breaks before parsing those cells as JSON.

The section also links to `/iiif/collection.json`. Jekyll builds this [IIIF Presentation 3 collection](https://iiif.io/api/presentation/3.0/#51-collection) from the same [manifest selection](../_plugins/iiif_collection.rb) as the item records. The build uses local catalogue data and requires no network requests or manifest cache. It excludes alternate endpoints, unconfirmed links, image services and collections. The four inventory manifests remain separate.

On 22 December 2026, 751 references across 436 records yielded 748 distinct manifest URLs. The collection follows bibliography order and preserves separate volumes and copies. Shared scans link back to each corresponding item page. Of the 748 manifests, 734 have a local preview of a plate or opening page. The other 14 remain in the collection without a thumbnail.

With JavaScript disabled, item navigation, bibliographic details, repository links, inventory passages and JSON-LD are available through plain HTML. The catalogue shows all entries. A viewer link opens a saved image or a repository resource. The 67 inventory targets without a cropped image have a page image URL derived from the cached canvas. JavaScript enables MiniSearch, facets, sorting, one-click copying and Universal Viewer.

After building, run `bundle exec ruby scripts/check_item_json.rb` to compare the standalone records to the embedded data and check identifiers, titles, canonical links, thumbnails, editions and manifests. This also verifies the four download links, compares the JSON and CSV contents to the YAML sources and checks collection order, labels and links back to the records. The check runs locally without contacting the repositories.

![Inventory records with scans, editions and thumbnails, and the seven most represented content providers on 13 December](catalogue-index-coverage.png)

Since this 13 December snapshot, the Internet Archive count has risen from 282 to 294 inventory records. The catalogue now lists 35 hosts, including the Royal Academy of Arts, the Deutsche Digitale Bibliothek and Radboud Universiteitsbibliotheek. Another 23 records gained IIIF access and opening previews through Gallica (18), Halle (4) and the Deutsche Digitale Bibliothek (1). Radboud added IIIF access for Octavo 168, which already had a Google Books preview. All 516 records with digital editions have at least one verified access route.

## Titles and identification

Catalogue headings show up to three lines of the bibliographic title. The complete title remains in the link text for search and sorting, in the expanded details and on the item page. Lot labels in headings stay in English and use the structured numbers, preserving distinct groups such as *Octavo 122 and 123–126*. Where the wording differs, the language switch reveals the original `format` in the **1801 sale catalogue** entry in both the expanded listing and the item page. Both versions are searchable. The catalogue downloads retain the original value.

The listing and item pages use the bibliographic `title`, preserving brackets already in the bibliography. The 1801 wording in `original_title` remains searchable and appears in **Catalogues and holdings** on the item page and in the listing’s expanded details. The 15 works without an independent 1801 title comprise 11 works documented at handover and four works bound into other volumes. Their persistent site identifiers still resolve. The description retains the research and its footnotes. Where the protocol quotes a title, `handover_title` preserves that wording separately. All 598 existing Markdown footnote definitions survive the changes. [Item-by-item title changes](inventory-title-changes.csv)

Eleven entries have partial wording, including ditto marks and two explicitly untitled collections of prints. Four titles or attributions are erroneous. The full record retains the 1801 transcription beside the bibliography. For example, the Homer entry at Anhang Quarto 3–4 preserves the printed continuation marks and records the expanded research transcription separately. When the bibliography itself gives only a provisional description, its wording remains provisional in brackets.

The data distinguishes title problems from errors elsewhere in an entry. Research identifies errors in 17 inventory descriptions and raises doubts about five more. For example, a wrong place of publication can coexist with a usable original title. Five bibliographical identifications carry the research designation *nicht verifiziert*. The [copy status filters](catalogue-facets.md#copy-details-in-research) follow the black headings and asterisks in the supplied Word source.

## Inventory scans

| Catalogue | Records with a scan target | Page targets | Passage regions |
| --- | ---: | ---: | ---: |
| Gilly sale catalogue (1801) | 533 | 533 | 533 |
| Oberbaudeputation (1825) | 0 | 0 | 0 |
| Oberbaudeputation (1848) | 143 | 154 | 144 |
| Akademie der Künste (1854) | 313 | 315 | 271 |
| Akademie der Künste (1893) | 311 | 312 | 299 |

Each target records the canvas URI, its zero-based index and the printed page. Region coordinates are pixel `x,y,width,height` values in the native canvas. Two distinct entries printed as Folio 15 have separate regions. The two records identified as Octavo 53a and 53b share one printed entry. The 15 works without an independent original lot have no independent 1801 clipping. The listing serves sale clippings locally. Opening a clipping takes the reader to that region in Universal Viewer.

The later catalogues have 768 ordinary page citations with scan targets. The 1848 scan also establishes an entry for the Odyssey at Anhang Quarto 3–4 on p. 114. Its citation is marked as a new observation. Of these, 704 could be aligned to a passage using catalogue wording, transcription and OCR. Additional targets record two cross-references, one disputed page, one shared reference and nine verified entries printed on a different page from the one cited. For instance, the research cites Gilly’s *Sammlung nützlicher Aufsätze* on p. 15 in 1848. The scan actually lists it on p. 14. Both pages are linked. The log preserves the research citation and the observed entry. Where only the printed page is known, the link opens the full page. The 1854 citation to p. 417 exceeds the digitized volume, and four preface page references on Octavo 96 have uncertain pagination. The 1825 catalogue retains its written citations. Its scan could not be established.

One IIIF Presentation 3 AnnotationPage per digitized catalogue is built under `/annotations/`. Each annotation links its target back to a persistent inventory record. Region targets use a W3C Media Fragments selector. The review log gives the evidence, including page-only and unresolved references. [Catalogue target log](catalogue-target-review.csv) · [Catalogue authority records](../_data/catalogues.yml) · [Target data](../_data/catalogue_targets)

## Digital editions

The terminology review clarified 15 edition notes across 13 records. Seven notes refer to the 1801 sale catalogue (Folios 1–3, 43, 46–47, 52 and 54, and Octavo 168). Eight cite the 2019 bibliography for dates, parts or volumes absent from the original entries (Folios 25, 68, 95 and 119, Quartos 72 and 94–95, and Anhang Octavo 73). The edition links and identification status are unchanged.

The [multi-volume review](multivolume-review.md) checks which parts the linked readers cover. It includes a [record-by-record log](multivolume-review.csv) and [candidate IIIF manifests](multivolume-candidates.csv). The counts below describe existing links. A record with digital access may cover only part of a set.

On 22 December 2026 the site’s self-hosted Universal Viewer was updated from 3.1.1 to [4.4.4](https://www.npmjs.com/package/universalviewer/v/4.4.4). The [viewer page](../assets/uv/uv.html) keeps existing `manifest`, `cv` and `xywh` links working. Inventory clippings open in single-page mode with Contents collapsed so the coordinates apply to one page and the passage has more space. Readers can reopen Contents. Digital editions retain the viewer’s standard thumbnail navigation.

The catalogue, item and About pages now open Universal Viewer in a native HTML `<dialog>`. This replaces Magnific Popup 1.1.0 and removes the separate jQuery 3.5.1 download. The [plugin maintainer](https://github.com/dimsemenov/Magnific-Popup#readme) has deprecated Magnific Popup. Jekyll copies the [browser script](../assets/js/manifest-viewer.js) directly into the site. No JavaScript build step is needed. With JavaScript disabled, the links still open the image or repository page.

Universal Viewer 4.4.4 [bundles jQuery 3.5.0](../assets/uv/umd/UV.js.LICENSE.txt) inside the viewer. The browser only loads that bundle when a reader opens a scan. When upgrading the viewer, check that Escape closes any viewer overlay first and then the catalogue dialog.

For future updates, keep the local viewer page and replace the bundled `dist/umd/` directory, `dist/uv.css`, `dist/favicon.ico` and `LICENSE.txt` from the npm package under `assets/uv/`. Update the version strings on the script and stylesheet URLs. Check the Internet Archive thumbnails for Anhang Octavo 49–50 and the 1848 clipping for Octavo 252. Both worked in the 4.4.4 browser test. The live 1801 manifest returned HTTP 403 to headless Chrome during the test, so its page and region were verified with the cached manifest and a local image fixture.

| Measure | Count |
| --- | ---: |
| Inventory records with verified digital access | 516 |
| Inventory records with IIIF access | 470 |
| Inventory records with a local opening preview | 510 |
| Distinct digitizations or volumes with a local opening preview | 898 |
| Distinct digitizations or volumes with a local plate preview | 377 |
| Catalogue records with a saved plate preview | 217 |
| Distinct IIIF responses cached, including inventories and collections | 814 |

The data has 884 access records. A set can contain several digitized volumes, and multiple inventory records can refer to one scan. The edition review therefore records 917 access-record and volume combinations. The page data stores the selected canvas or native page, the selection method, the image URL where reusable and the local WebP. Repository rights URIs are retained where supplied. [Edition review](edition-page-review.csv) · [Changed edition links](edition-link-changes.csv) · [Selected pages and plates](../_data/edition_pages.json)

**23 December 2026 · Google Books source libraries**

All 65 Google Books volumes across 59 catalogue records carry an “Original from” credit in their bibliographic information. The [library log](google-books-libraries.csv) preserves the wording, date of digitization, source URL, normalized contributor key and any matching library reader and manifest. Google remains the host. A credit naming a local library such as Bamberg, Augsburg or Coburg identifies that institution as the contributor. The Bavarian State Library hosts the matching IIIF reader. The Google Books digitization date is separate from the publication date.

The [Austrian](https://labs.onb.ac.at/en/dataset/catalogue/) and [Bavarian](https://www.digitale-sammlungen.de/de/schnittstellen) library records yielded **20 corresponding scans**. Each Google entry links to its counterpart with `also_at`. Each counterpart has its own entry with a checked IIIF manifest and a MODS or MARCXML record. We compared the title, imprint, volume and visible markings, including the [Dresden title page](https://www.digitale-sammlungen.de/en/view/bsb10469975?page=5) and the Bamberg shelfmark in [Budberg’s essay](https://books.google.com/books?id=n4c85PflLBcC&hl=en&source=gbs_navlinks_s). A library credit on its own does not establish a match. For the other 45 Google entries no corresponding IIIF reader was verified.

Four additional Vienna scans supply the second part of Borch, the first volumes of Stolberg’s Homer and Smith’s *Gallische Alterthümer*, and the [1789 first division of the Repertorium](https://data.onb.ac.at/ABO/%2BZ157062409). They have independent entries without a Google counterpart. Together these 24 manifests add IIIF coverage to 16 catalogue records. The IIIF collection contains 806 distinct manifests.

**23 December 2026 · Search for missing digital editions**

The [search log](digital-editions-recheck.csv) covers all 60 identified records without a digital edition at the start of this pass. It records searches, comparison identifiers and decisions for each PID. The five unidentified works were excluded. The search used title fragments, surnames, dates, spelling variants and publishers. Ten records had BnF, ESTC or STCN matches in `_data/bibliography.yaml` on `codex/bibliographic-matches`. These helped check editions. A catalogue entry alone was insufficient evidence of an accessible copy.

Of the 60 records, 19 have a matching digitization, nine have only partial coverage, five have only related editions and 27 remain unresolved. These categories describe the best link for each work. They do not certify every leaf or establish ownership of a specific impression. The 65 new links include 19 Google Books scans, 14 Internet Archive scans, 15 Rijksmuseum sheets, seven Met prints, five Musenalm selections, three Munich scans, one e-rara volume and one Cnum edition. The build includes 33 additional IIIF manifests across 15 catalogue records. All 65 have opening previews, including the print itself for individual sheets. There are also 18 new plate previews.

- [Holland’s Pisé](https://archive.org/details/bim_eighteenth-century_communications-to-the-bo_1797_1/page/n568/mode/1up) starts in the appendix on cottages. The viewer opens at canvas index 568. [Milizia](https://books.google.com/books?id=q3Qv6H-Hm3sC) has three separate scans. [Le voyageur à Paris](https://books.google.com/books?id=2Oe_mZT5SvQC) has all three volumes in a single scan of the 1800 edition. The [multi-volume log](multivolume-review.csv) records the remaining gaps.
- For Folio 115, the Met’s [Piazza San Marco](https://www.metmuseum.org/art/collection/search/814976) and six companion views were compared with the [illustrated description of Brustolon’s expanding series](https://www.robinhalwas.com/index.php?controller=attachment&id_attachment=127&name=018022-Brustolon.pdf). For Folio 101, the Rijksmuseum groups the [warrior heads](https://www.rijksmuseum.nl/en/collection/object/Mannenkop-met-gesloten-ogen--575e2a654954e03e38c2875053b91236) and helmets under the Berlin Zeughaus. Five composite sheets have only a possible association with Rode’s *Larven*. The notes retain that qualification.
- The French [1792 calendar](https://musenalm.de/almanach/827/) and the German [1793 issue](https://musenalm.de/almanach/828/) show the two frontispiece portraits described in the bibliography. The 1793 link is marked as a related edition because Gilly’s listing is French.
- Google Books uses signed image addresses for the [Dresden title page](https://books.google.com/books?id=mI1CAAAAcAAJ&pg=PR1) and [Patte’s Louvre engraving](https://books.google.com/books?id=qPFPAAAAcAAJ&pg=PA11). The stable reader links and local previews are retained. The thumbnail restoration script skips these two images.

**22 December 2026 · Radboud Universiteitsbibliotheek.** Octavo 168 now includes [Arkstée’s Nijmegen edition of 1788](https://bijzonderecollecties.ubn.ru.nl/digital/collection/p21010coll14/id/720071), printed by Isaac van Campen (shelfmark OD 241 c 77). The 1801 sale catalogue specifies Amsterdam 1739. The 1733 Google Books copy remains available. Radboud’s [record](https://bijzonderecollecties.ubn.ru.nl/digital/api/singleitem/collection/p21010coll14/id/720071) notes the loss of the title page and some engravings. The viewer opens at the surviving half-title on image 5 of 399. A separate preview preserves the folding plate on image 150.

The [supplied page](https://bijzonderecollecties.ubn.ru.nl/digital/collection/p21010coll14/id/719721/) is printed page 20, image 50. It remains available under **Source links**. The catalogue uses the [direct IIIF manifest](https://bijzonderecollecties.ubn.ru.nl/iiif/2/p21010coll14:720071/manifest.json) returned by the supplied redirect. Its 399 canvas identifiers match the order of the library’s page list.

**22 December 2026 · Royal Academy of Arts.** The catalogue maintainer confirmed access to the [Royal Academy copy of folio 10](https://www.royalacademy.org.uk/art-artists/book/ruins-of-the-palace-of-the-emperor-diocletian-at-spalatro-in-dalmatia-by-r). The reader is now verified. No IIIF manifest or title image has been recorded for this copy.

**22 December 2026 · Getty Research Institute.** Four unconfirmed HathiTrust readers were replaced with Internet Archive scans. [Folio 18](https://archive.org/details/gri_33125008467892), [folio 19](https://archive.org/details/gri_33125008467959) and [folio 54](https://archive.org/details/gri_33125008448025) already had the corresponding Internet Archive entries. The first two share their ARKs with the old handles. Folio 54 bears the date 1750 on the title page. The Getty record dates this copy to 1761 and mentions Piranesi’s move to Palazzo Tomati.

The new scan of [folio 52](https://archive.org/details/gri_33125009356631) contains both volumes of the 1726 Hague edition of Palladio. The sale catalogue leaves the edition uncertain. The [manifest](https://iiif.archive.org/iiif/3/gri_33125009356631/manifest.json) contains 658 canvases. We checked the title page at index 4 against the scan metadata and selected the architectural plate at index 522 by eye. Both indices start at zero. The [audit log](digital-editions-log.csv) preserves all four former reader URLs.

Selections use manifest structures, canvas labels, explicit starts, Internet Archive scan metadata and visual inspection. When a labelled canvas showed a verso, frontispiece or subscriber list, the adjacent scans were checked. Native repositories with public page metadata or galleries also have previews. Examples include Arachne, Architectura, Polona and TU Berlin. A labelled opening leaf, bound cover, manuscript page or artwork is identified as such when it stands in for a conventional title page. The edition table shows the corresponding source and volume. A plate can be a map, architectural drawing, engraving or frontispiece.

**Biblioteka Narodowa · Polona** provides a limited IIIF service for the two editions linked here, Folio 51 and Octavo 159–167. The audit found individual page images through the IIIF Image API, plus separate JSON for the object and page list. The former IIIF Presentation manifest URLs returned HTTP 404. The Polona thumbnails open individual page images. Use **Edition homepage** to browse the full volume in Polona’s reader. Both records count under **With IIIF**, and Octavo 159–167 also has a Presentation manifest through the Internet Archive. [Edition audit](digital-editions-audit.md) · [Recorded endpoints](../_data/digital.yaml)

**22 December 2026 · Bibliothèque nationale de France, Gallica.** The viewer uses the [BnF’s IIIF Presentation 3 service](https://api.bnf.fr/fr/api-iiif-de-recuperation-des-images-de-gallica). The manifest URL is built from the digitized document’s ARK. For example, [octavo 240](https://gallica.bnf.fr/ark:/12148/bpt6k96028865) uses [this manifest](https://openapi.bnf.fr/presentation/iiif/gallica/1.0.0/presentation/v3/ark:/12148/bpt6k96028865/manifest.json). For serials the BnF catalogue identifier can refer to the whole run. The [1798 issue list](https://openapi.bnf.fr/date/periodique/gallica/1.0.0/Issues?ark=ark:/12148/cb34529963r/date&date=1798) identifies the first volume of octavo 202 as `bpt6k62469082`.

All 46 Gallica editions across 37 inventory records returned valid manifests with 13,328 canvases in total. Each has a visually checked title page and 32 have a separate plate preview. The initial request for `bd6t5405294d` returned HTTP 502 and a delayed retry succeeded.

The earlier `https://gallica.bnf.fr/iiif/ark:/12148/{identifier}/manifest.json` addresses appear under **Source links**. The YAML marks these with `role: alternate` so they do not duplicate the viewer or trigger extra downloads. The original review recorded 21 HTTP 403 responses on that host. Two legacy manifests were previously cached. Verification of the current service does not establish availability of the 44 other legacy URLs.

**22 December 2026 · Universitäts- und Landesbibliothek Sachsen-Anhalt.** Each of the six Halle editions has a public METS record that gives the exact IIIF Presentation 2 manifest URL. For example, the [METS record for Klein Format 4](https://opendata2.uni-halle.de/oai/dd?verb=GetRecord&metadataPrefix=mets&identifier=oai:opendata2.uni-halle.de:1516514412012/9611) links to [this manifest](https://opendata2.uni-halle.de//json/iiif/1516514412012/9611/a2e5ba98-991e-448e-bf22-22db110724eb/manifest). Each manifest lists the DOI used for the edition homepage. The URLs preserve both slashes in Halle’s manifest identifiers.

The six manifests contain 1,736 canvases. We checked each *Titelblatt* range against the scan and saved six title pages and five plates. Klein Format 4 and Octavo 64 already had IIIF scans elsewhere. Octavo 16, Octavo 19–24, Octavo 142 and Anhang Octavo 127 gained their first IIIF scans. The title page of Anhang Octavo 127 confirms the Berlin edition published by Mylius in 1776 (MDCCLXXVI), so the digital record now uses the numeric year and omits the related-edition flag.

**22 December 2026 · Bibliothek der Franckeschen Stiftungen.** The [original reader for Anhang Octavo 3](https://nbn-resolving.de/urn:nbn:de:gbv:ha33-1-216010) and the library’s [IIIF manifest](https://digital.francke-halle.de/fsaad/i3f/v20/1076457/manifest) both returned HTTP 403 (Forbidden) when checked. The original access record retains its `catalogue_attested` status.

The [Deutsche Digitale Bibliothek](https://www.deutsche-digitale-bibliothek.de/item/T5OTNW3BQUAODACPVOJ4T6WOWXIVVKJ6) provides a working reader for the same scan of Joseph Leonini’s *Italienisches Lese- und Wörterbuch, zum Gebrauch des Berlinischen Gymnasiums* (Berlin, 1797). Its [METS record](https://api.deutsche-digitale-bibliothek.de/items/T5OTNW3BQUAODACPVOJ4T6WOWXIVVKJ6/source/record) confirms the Francke URN. The thumbnail opens the title page, image 3 of 280. It is a resized WebP of the library’s [title-page image](https://iiif.deutsche-digitale-bibliothek.de/image/2/9d222b38-8c2b-4c1d-acaf-4e7c40463f22/info.json), licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). The IIIF filter counts this image service. Both providers lead to one inventory record.

Berlin State Library image requests were rate-limited even where the manifest identified a title canvas. The Royal Academy record has no verified public title image in this review. A blank plate field means that no suitable plate was confirmed for that volume during the review. The log distinguishes unavailable images from the absence of a known digital edition.

**23 December 2026 · Universität der Künste Berlin.** The [OPUS digitization](https://opus4.kobv.de/opus4-udk/frontdoor/index/index/docId/920) of Quarto 52 shows RK 0045 on the title page, with Meyer and Böttiger as authors and Weimar 1794 as the imprint. The online date is 2015. The public PDF has 89 scan pages, including three plates at the end. The title page and plate previews use PDF pages 1 and 88, rendered with Poppler at a maximum of 560 pixels and encoded as WebP. The repository supplies RIS and BibTeX metadata. No IIIF manifest was listed.

**23 December 2026 · Internet Archive.** Octavo 172 now links to [Kearsleys’ stranger’s guide](https://archive.org/details/bim_eighteenth-century_kearsleys-strangers-gu_kearsley-catharine_1791). The first scan shows the undated London imprint of C. and G. Kearsley. The [foldout plan](https://archive.org/details/bim_eighteenth-century_kearsleys-strangers-gu_kearsley-catharine_1791/page/n15/mode/1up) shows new buildings up to 1791, and [printed page 320](https://archive.org/details/bim_eighteenth-century_kearsleys-strangers-gu_kearsley-catharine_1791/page/n342/mode/1up) matches the extent in the bibliography. The title page and plan are saved as the opening and plate previews. I also recalculated the table above from the current catalogue, page selections and local cache.

## Search and reproducibility

The catalogue reserves the sidebar and toolbar space as soon as the page renders. On small screens the filter panel starts closed. Returning to a filtered or sorted catalogue shows the loading indicator while the saved query is applied, so the full list does not appear first. With JavaScript disabled, the entries use the full width.

MiniSearch indexes the bibliographic title, 1801 transcription, author credit, contributor names, imprint, lot, shelfmark, persistent identifier, description, copy notes and subjects. By default the list follows bibliography order. Sorting by the 1801 sale catalogue uses scan order and vertical position.

Entering a search term switches to **Search relevance**, with the most relevant matches first. A manual sort chosen during a search stays in effect while the term or filters change. Clearing the search restores the previous sort and direction. **Reset all** returns to bibliography order.

The query string preserves the search, filters, matching choices and sort order. A shared search such as `?q=Berlin` uses relevance unless the URL specifies a sort, such as `?q=Berlin&sort=title`. On Back and Forward navigation, the catalogue restores selections by value because the order of the checkboxes changes with the counts. For example, opening a record from `?format=folio` and going back should still show **Folios** checked and 113 results.

**Catalogues and holdings** combines the 1801 sale catalogue, citations in the four later catalogues and holdings identified by a Universität der Künste Berlin shelfmark. **Digital editions** includes availability and IIIF access. An unconfirmed historical reader alone does not count as an identified digital edition. **With IIIF** includes both Presentation manifests and page-image services. **Research** groups copy status, annotations, illustration details, unverified works and issues with titles and descriptions in the 1801 inventory.

Each selected group narrows the search. Selecting two or more values in any one group reveals its matching control. **Match any** accepts at least one selected value and **Match all** requires every selected value. Reducing the selection to fewer than two hides the control and restores **Match any**. Each item has a single format, so choosing **Match all** for different formats returns no records.

Options are sorted by descending count, then alphabetically. In **Match any**, counts show how many records meet each option with the other groups applied. In **Match all**, they show how many current records also meet that option.

- Selecting both Akademie der Künste catalogues returns 341 records with **Match any** and 283 with **Match all**.
- Selecting **With digital editions** and **Without IIIF** with **Match all** returns 43 records.
- Selecting **Universität der Künste Berlin holdings** and **Without digital editions** returns 15 records. The equivalent query is `?inventories=udk&digital-editions=no-digital`.

From the repository root, `python3 scripts/cache_manifests.py` reuses cached responses and recorded errors. Use `--retry-errors` for a deliberate new attempt. The cache stores compressed original responses, indexed by URL. Thumbnails can be restored using `python3 scripts/cache_edition_thumbnails.py` with Pillow installed. Requests are serialized within each host with a delay, and the downloaders defer further work for a host that reports rate limits. The BnF allows [five manifest requests per minute per IP](https://api.bnf.fr/fr/api-iiif-de-recuperation-des-images-de-gallica). The script spaces them at least 13 seconds apart. Jekyll serves the selected static previews and excludes the research cache. [Cache index](../_cache/iiif/index.json) · [Earlier edition audit](digital-editions-audit.md)
