# Sources and abbreviations

The [source data](../_data/sources.yml) transcribe the reference lists in Michael Bollé and María Ocón Fernández, *Die Büchersammlung Friedrich Gillys (1772–1800)*, Berlin, Gebr. Mann, 2019, pp. 563–573. See the [link log](source-links.csv) for individual matches and the [review queue](source-review.csv) for unresolved citations and conflicting details.

## Transcription log

The original scan is `source_data/202612231015.pdf`. The local reading copy in `source_data/output/pdf/` keeps all twelve pages in sequence. I turned PDF pages 1, 2, 4, 6, 8, 10 and 12 through 180°, straightened tilted text, cropped facing pages and scanner margins, and added section bookmarks and printed page labels. I checked the rendered pages and verified that all twelve embedded scan images match the originals. The repository and site build exclude `source_data/`.

| PDF pages | Printed pages | Contents | Entries |
| --- | --- | --- | ---: |
| 1 | 41 | Instructions for reading the catalogue, retained in the PDF | — |
| 2–7 | 563–568 | Verzeichnis abgekürzter Literatur | 79 |
| 8–11 | 569–572 | Verzeichnis der ungedruckten Quellen (Archivalien) | 30 |
| 12 | 573 | Abkürzungen | 67 |

This is an AI-assisted transcription checked visually against the scan and compared with German OCR. The entries follow the reading order of the printed columns. I joined line wraps and divided words, retained historical spellings, and separated labels from their explanations. The keys are editorial identifiers. Keep them stable when making corrections. Each `pages` array gives the printed page or pages where the entry appears.

- **Literature** pairs each short `label` with its full `citation`. Heinsius 1812 and Strecke 2000-5 each span two columns. Wallé 1899 spans pp. 567–568. The heading “Wittman 1991” and the name “Wittmann, Reinhard” differ in print.
- **Archives** contains 29 files at the Geheimes Staatsarchiv Preußischer Kulturbesitz and the Sammlung Soldan at the Kupferstichkabinett. Each `repository` points to a name in `repositories`. The titles come from the file covers and can differ from finding aids, as the printed `archive_note` explains. The title and `shelfmark` are separate, without enclosing quotation marks. The scan gives no shelfmark for the Sammlung Soldan. Eight entries carry an explicit “Abgekürzt” line, stored as `abbreviated`. Several files can share the same shortened series name.
- **Abbreviations** pairs a case-sensitive `label` with its German `expansion`. The two paired rows also have individual `forms`, giving 69 forms in 67 rows. The transcription retains “o. O” and “korigiert(e)” as printed. “Gr.” and “gr.” have different meanings.

## Initial survey

I checked `description`, `remarks`, `annotations`, `other_details`, `ownership`, `binding`, `extent` and `illustrations` in [the catalogue](../_data/index.yaml), including footnote definitions. These counts describe possible links before editorial review. They exclude catalogue quotations, structured price references, titles and imprints.

- Exact, case-sensitive matches on word boundaries found **158 mentions of 43 literature labels in 107 records**. Of these, 149 occur in footnotes. The [collection essays](../_data/collections.yml) add two further mentions, of Höper 1999 and Kruft 1986.
- The printed label “Evers/Thoenes I–II, 2011” also has **17** volume-specific candidates, 15 for I and two for II. “Dobai 1974–84” has **15** candidates citing 1974 or 1975. Check these against the set and retain the volume or year the researchers used. Some references, such as “Lammert 1964” in Octavo 55, have no entry in these pages.
- **52 footnotes in 46 records** mention the GStA or Sammlung Soldan. Together, exact literature labels and these archival mentions occur in 134 distinct records. The following table groups the archival candidates by file number and series, counting each footnote once.

| Reference in the notes | Source ID | Footnotes |
| --- | --- | ---: |
| Rep. 76 alt IV, Nr. 53 | `gsta-i-76-alt-iv-53` | 32 |
| Abt. 30 II, Nr. 4 | `gsta-ii-30-ii-4` | 12 |
| Rep. 93 D, Nr. 947 | `gsta-i-93-d-947` | 1 |
| Abt. 12, Pommern, Bausachen, Nr. 8 | `gsta-ii-12-bausachen-8` | 1 |
| Rep. 76 alt, Abt. III, Nº 145 | `gsta-i-76-alt-iii-145` | 1 |
| Sammlung Soldan | `sammlung-soldan` | 5 |

**Date to review.** On p. 570 the reference for Abt. 30 II, Nr. 4 reads “[ab 1804]”. Five matching endnotes in the supplied Word file agree. Seven read “[ab 1894]”, in Folios 4, 8, 20–24, 39, 42, 54 and 89. The existing YAML preserves the Word readings. The links retain these dates and flag the seven differences in the review queue.

## Linking log

The [link log](source-links.csv) records 2,126 decisions. The [review queue](source-review.csv) lists exceptions, including candidate IDs and excerpts from the original text. Both logs use the item PID in `record`, or the collection ID for a shared essay. The `field` path uses zero-based array positions. The `note` column identifies a Markdown footnote. An occurrence number distinguishes repeated identical matches within the same field and note.

| Link log category | Count | Basis |
| --- | ---: | --- |
| `label` | 159 | Exact literature label, including references in the collection essays and the price note on Folio 52 |
| `variant` | 59 | Volume, year, punctuation, full title or catalogue wording identifies a listed work |
| `archive` | 57 | Repository, series and file number, or an explicit mention of Sammlung Soldan |
| `ibid` | 11 | “Ebenda” with an identifiable earlier citation in the record or essay |
| `abbreviation` | 732 | First use of selected bibliographic and institutional abbreviations |
| `currency` | 279 | First use of a currency in each price note |
| `heading` | 829 | Structured catalogue and price references, linked by key at build time |

The first six categories account for 1,291 Markdown links in 418 catalogue records and six links in three shared essays. Repeating the essays on their member pages brings the total to **2,160 links on 477 item pages**, including the structured headings. The log counts the shared text once. Existing item links, emphasis, footnote identifiers and quoted catalogue titles are preserved. I removed one trailing space on each of 21 edited lines.

### Editorial decisions

- I matched the complete archival reference before considering individual abbreviations. Five more archival footnotes occur in `original_title` in Octavos 99, 169, 177–178 and 19–24. The 1801 title itself is unchanged. The two Soldan references introduced with “Ebenda” in Folio 11 link to the collection. Letter dates and inventory numbers remain in the note.
- The Evers/Thoenes I and II citations link to the two-volume set. Dobai 1974 and 1975 link to the 1974–84 set. I retained the original volume, year and locators, including the three different Justi references. Abbreviated Akademie catalogue references were matched by year.
- The abbreviation pass uses case-sensitive forms and avoids existing links, historical quotations, initials and ambiguous single letters. I linked selected forms once per description, copy section or essay. Common connective words such as “u.” remain plain. In prices, “Th.” and “Rth.” point to “Thl.” and “Rthl.” where the recorded currency confirms that reading. “Gr.” is linked in money amounts only. Its printed expansion gives both senses.
- `structured` in [sources.yml](../_data/sources.yml) maps the 1854 and 1893 Akademie catalogues, Rost 1786 and Heinsius 1793 and 1812 to literature IDs. This preserves the separate scan links, price evidence and dates. Undated Heinsius references and the 1813 label have no direct mapping.

### Review queue

| Status | Occurrences | Action |
| --- | ---: | --- |
| `held` | 19 | Left unlinked pending identification. Check the two Philipp 1997 titles, Häberle 1995 versus 1994, the online AKL, the Höper imprint, the Heinsius editions and the first note in Quarto 7. |
| `linked` | 8 | The explicit reference identifies a target, but a detail disagrees. Seven notes have the archival date conflict above. Octavo 148 cites Philipp 1997-2, p. 234, outside the article’s pp. 173–80. |
| `unlisted` | 89 | Left unlinked. These 35 distinct short forms, including Lammert 1964, ALZ, ADB and NDB, have no entry in the supplied lists. This is a list of candidates encountered during matching, not an exhaustive bibliography of every work mentioned in the prose. |

Review the `held` and `linked` rows first. Check each note in context before changing the target. For a confirmed match, wrap only the original wording in Markdown and keep the page or leaf number outside the link. Add the decision to the link log and update the review row. Document any later additions to the printed lists with their own provenance.

## Maintaining links

The [static bibliography](../sources.html) uses the source keys as anchors at `/sources/`. Examples from Quarto 94–95, Quarto 56, Folio 25 and Folio 42 follow.

```markdown
in: [Führ/Teut 2008](/sources/#fuehr-teut-2008), S. 33-48
[GStA PK, I. HA, Rep. 76 alt IV, Nr. 53](/sources/#gsta-i-76-alt-iv-53), Bl. 71
[Sammlung Soldan](/sources/#sammlung-soldan), Brief an Levezow
in der Bibliothek der [UdK](/sources/#abbr-udk)
```

The [metadata include](../_includes/metadata-value.html) handles the base URL and Markdown. Use plain text for the link label. The [Jekyll filter](../_plugins/source_tooltips.rb) adds an escaped German tooltip and a unique description ID for each occurrence on an item page. CSS opens the tooltip on hover or keyboard focus. The [optional script](../assets/js/source-tooltips.js) positions it, allows time to cross wrapped lines and dismisses it on Escape. Follow the link by click, tap or Enter. Catalogue listing details use ordinary links so tooltip text stays out of search. Catalogue JSON and CSV keep the Markdown.

## Verification

Run `bundle exec jekyll build` and `bundle exec ruby scripts/check_item_json.rb`. Restart an existing Jekyll watcher after changing Ruby plugins. The checks cover source anchors, links, tooltip IDs and content, catalogue headings, price labels and exports.

For this pass, I tested root and `/review` builds, checked the log against all item pages, and compared the visible text of the main metadata columns and JSON-LD with a pre-link build for all 548 records. The comparison caught “2. Aufl.” turning into a numbered list in Folio 46–47. Protecting the initial number in the metadata renderer fixed it. The final comparison found no differences after normalizing whitespace and excluding tooltip text.

I tested desktop and narrow layouts in Chrome with JavaScript enabled and disabled, including the long archival reference on Folio 42, Quarto 94–95’s literature notes and the abbreviations and folded references on Folio 10. I checked hover, focus and Enter navigation in both modes and Escape dismissal with scripting enabled.
