# Historical prices in Heinsius and Rost

The [verification log](price-verification.csv) covers every Heinsius and Rost citation in the [catalogue](../_data/index.yaml). Each row represents one item and one cited source. The prices are offers recorded in the book and art trade. They cannot establish Gilly’s purchase price or prove that he owned the edition advertised.

## Coverage

The two sources account for **202 records**. Of these, 200 carry an amount and two explicitly report an entry without a price. Five records cite both Rost and Heinsius, bringing the total to **207 citations**. This count is distinct from the number of items with prices across all sources.

| Citation in the bibliography | Citations | With a passage | Verified | Qualified |
| --- | ---: | ---: | ---: | ---: |
| Rost (1786) | 18 | 17 | 11 | 1 |
| Heinsius (1793) | 183 | 181 | 126 | 34 |
| Heinsius (1812) | 3 | 3 | 2 | 0 |
| Heinsius (1813) | 1 | 1 | 0 | 1 |
| Heinsius, year unspecified | 2 | 2 | 0 | 0 |
| **Total** | **207** | **204** | **139** | **36** |

The site shows 209 links to passages on 200 item pages. Three citations need two passages within one edition. Two undated citations each have evidence in two editions. Some records share a passage and its saved image.

## What the log records

Use `pid` to join the log to a catalogue record and `citation` to look up its original `price_references` entry. `index` is the order in the bibliography. The catalogue data and the wording in `cited_text` retain the researchers’ readings. `scan_price` gives a separate, abbreviated reading of the relevant price or prices. A blank means no price was visible or no passage could be identified. No currencies were converted. The abbreviations `thl`, `rthl` and `gr` stand for thalers, Reichsthaler and groschen. A slash separates alternatives. For long lists the log gives the relevant examples or limits.

`passages` pairs each digitized source key with a printed page or column. The vertical bar separates multiple passages. The `status` evaluates the citation as a whole. `note` explains exceptions.

| Status | Count | Interpretation |
| --- | ---: | --- |
| `verified` | 139 | The relevant amount or range agrees with the entry for the publication specified in the price note. |
| `qualified` | 36 | The amount agrees, with context such as a variant title, printing date, material or scope. |
| `related` | 13 | A related work, translation, edition or set offers comparative evidence. The specific quotation remains uncertain. |
| `discrepancy` | 9 | The entry differs in amount, number of parts or another material detail, or the reported amount is absent. |
| `partial` | 3 | Only part of a quotation or identification could be confirmed. |
| `ambiguous` | 3 | More than one entry or edition could explain the quotation. |
| `unlocated` | 3 | No suitable passage was found in the digitized copy. |
| `unpriced` | 1 | The matching entry has no price, as reported. |

## Sources and review

The [source file](../_data/price_sources.yaml) records the edition, library, shelfmark, persistent link, manifest and rights statement for each scan. The review used locally cached scans and OCR to locate candidate entries. The printed lines and price columns were checked visually, including adjacent editions, ditto marks, paper options and instalments. Handwritten additions can differ between copies.

- [Rost, Leipzig, 1786](https://gdz.sub.uni-goettingen.de/id/PPN374889082). The art books appear in the first part, especially pp. 23–41. The other parts concern [sculpture](https://gdz.sub.uni-goettingen.de/id/PPN374889228) and [music](https://gdz.sub.uni-goettingen.de/id/PPN374889287). The 17 links point to the first part.
- [Heinsius, Leipzig, 1793](https://doi.org/10.3931/e-rara-14517). The ETH-Bibliothek copy comprises four volumes in a single manifest. Searches covered surnames, alternative spellings, titles, cross-references and the French supplement in volume 4. The 186 links use volume and printed page. The opening text page of volume 1 has no printed number and precedes page 2.
- Heinsius, 1812–13. The Bayerische Staatsbibliothek provides separate manifests for [A–F](https://www.digitale-sammlungen.de/en/view/bsb10710847), [G–M](https://www.digitale-sammlungen.de/en/view/bsb10710848), [N–S](https://www.digitale-sammlungen.de/en/view/bsb10710849) and [T–Z, novels and plays](https://www.digitale-sammlungen.de/en/view/bsb10710850). All six links point to printed columns in volume 2. The column heading uses Reichsthaler where the bibliography sometimes uses Thl.

### Cases worth revisiting

- **Folio 64–65.** Volume 4 of Heinsius (1793), p. 417, gives 22 thalers 8 groschen for Winckelmann’s *Alte Denkmäler*. The bibliography gives 22 thalers 3 groschen. Rost lists the Italian edition separately.
- **Quarto 59.** The bibliography cites 1813. Glasewald’s description of the garden at Machern appears in the 1812 volume, col. 128. It costs 7 Reichsthaler, or 11 coloured.
- **Octavo 53a and 53b.** Both Heinsius editions give 3 groschen for the 1791 work on earth bricks. The researchers did not specify the lexicon year. Each record links to both entries and retains its undated citation.
- **Folio 59–62.** Rost’s Naples edition and the six-part set listed by Heinsius differ from the quotations. Both clippings are comparative. Neither confirms the cited amount.
- **Unlocated.** The sterling prices for Sayer in Rost (Folio 88), the reported handwritten reference to Grotesken in Heinsius (Octavo 61) and the separate price for *Vasa Murrina* (Octavo 85b) remain open. The Portland vase text bound with the latter has its own record. No passage was assigned on the strength of the price alone.

## Maintaining the links

For search, **Heinsius (1793)** includes the two undated references and **Heinsius (1812)** includes the 1813 reference. Earlier links to the separate filters select the corresponding group. The original source labels remain on item pages and in the data. The **Catalogues and holdings** filters include unpriced references and can be combined with holdings using **Match all**.

On item pages, **Historical price references** starts collapsed. Each quotation appears once, followed by any review notes and matching scans. The AI tag distinguishes the review notes from the original quotation. The link beneath the title opens this section directly. The disclosure and local WebP files work without JavaScript.

Each file in [catalogue targets](../_data/catalogue_targets/) is named for the digitized source. It maps a PID to one or more passages. The optional `citation` key preserves a different original reference. `canvas_index` is zero-based within the manifest. `canvas` and `xywh` identify the IIIF target, with coordinates in canvas units in left, top, width, height order. The item links use `viewer_xywh` when needed. Rost’s manifest describes 300 × 400 canvases while the shared viewer zooms in full image pixels. The Munich links allow some extra space beside the narrow columns for the viewer controls. The annotations retain the exact selection.

Add a local clipping to `assets/img/catalogue/<source>/` and set `image`, `locator`, `status` and any `note` on the target. For a citation without a passage, put the note under `unlocated` in the source file instead. Update the log at the same time. For a new annotated manifest add a template in [annotations](../annotations/) using its source key. The About page lists each source and includes links under **Open data → Catalogue annotations** for those with targets.

Run `bundle exec jekyll build` and `bundle exec ruby scripts/check_item_json.rb` to check the review against the catalogue and generated pages. The checks cover citation text, filters, images, viewer links, annotation targets and links from About. They require no requests to the libraries.
