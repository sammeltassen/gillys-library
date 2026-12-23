# Sources and abbreviations

The [source data](../_data/sources.yml) combine the reference lists in Michael Bollé and María Ocón Fernández, *Die Büchersammlung Friedrich Gillys (1772–1800)*, Berlin, Gebr. Mann, 2019, pp. 563–573, with later identifications. See the [link log](source-links.csv) for each link and the [review log](source-review.csv) for the evidence and remaining uncertainties.

## Access links on the Sources page

The [access table](../_data/source_access.yml) uses the stable keys in [sources.yml](../_data/sources.yml). The links are editorial additions. The printed citations and the evidence for later identifications remain separate. The Sources page no longer opens with a link to this log. About still links here.

The review on 23 December 2026 found access links for **113 of 116 literature entries**. Four entries have both a Gilly record and a digital edition.

| Destination | Entries | Checks and scope |
| --- | ---: | --- |
| Gilly’s Library | 7 | Five catalogue records. Compare the work, imprint and dates. For a periodical, check which issues Gilly owned. |
| Digital editions | 53 | Scans, e-books, chapters, online reference works and an index of scans for Thieme/Becker. Some require library access. |
| German National Library (DNB) | 57 | Compare the title, author, year, edition and volume in the [DNB catalogue](https://portal.dnb.de/). For articles, the link label identifies a containing volume or journal. |

### Edition and date decisions

- Böttiger, Dalberg, Kearsley and Moritz link to Octavo 244, 4, 172 and 201 respectively. Quarto 76–82 probably represents the first seven issues of *Sammlung nützlicher Aufsätze*. Eytelwein and Riedel fall within that run. Zitelmann appeared in 1803. The [TU Berlin scans](https://digital.ub.tu-berlin.de/view/work/BV002599571/1) supply direct links to all three articles. The printed page numbers repeat between parts, so I checked the headings in the OCR.
- Sulzer’s cited edition dates from 1792–99. Octavo 37–40 describes the 1786–87 edition. I linked [the later edition’s four volumes and index](https://enzyklothek.de/en/werk/sulzer-1792-1799-%E2%80%93-allgemeine-theorie-der-schonen-kunste-7e9373d8-f4c0-47c6-a1f8-7266267a8a00) individually. Rode 1788 and Perronet 1820 also differ from the editions in Gilly’s catalogue.
- The fourth Heinsius volume bears the date 1813. The links distinguish [Kruft’s sixth edition](https://www.chbeck.de/kruft-geschichte-architekturtheorie/product/34265651) from the cited second edition, the [1971 Pollak/Schudt reprint](https://archive.org/details/leguidediromamat0000schu) from the 1930 original, and the [2022 Stoll reprint](https://doi.org/10.1515/9783112527849) from 1960.
- [Internet Archive’s Mallgrave record](https://archive.org/details/architecturalthe0000unse_s3j6) describes both volumes and gives 2006. The cover and [Open Library edition](https://openlibrary.org/books/OL11649888M) identify volume 2. I could not confirm a scan of volume 1.
- The DNB dates [Cilleßen](https://d-nb.info/957342802) to 1999 and [Schömig](https://d-nb.info/891404686) to 1989. [Häberle’s 1995 record](https://d-nb.info/94557066X) explicitly identifies the 1994 dissertation. The [Moritz volume](https://d-nb.info/968478433) gives 1786–1793 in its title. The bibliography gives 1789–1793. The [contents](https://d-nb.info/968478433/04) confirm D’Aprile, Münter and Platz-Horster.
- No matching digital edition or DNB record was confirmed for Dobbert’s 1884 offprint, the 2010 Rome exhibition catalogue or issue 115 of the 1799 *Königsberger Intelligenz-Zettel*. The Rome entry retains its [French national library record](https://catalogue.bnf.fr/ark%3A/12148/cb421834143) as evidence.

### Archival inventories

Of the 29 GStA citations, 24 link to the specific file in a finding aid. I compared the shelfmark, subject and date range and used the file anchor on the inventory page. Cover titles sometimes differ from inventory titles, as the printed list notes. The [GStA archive database](https://gsta.preussischer-kulturbesitz.de/recherche/archivdatenbank.html) is the starting point for the three Generaldepartement files, the Generalfinanzkontrolle file and the Kultusministerium file where I could not confirm an individual entry. The [Kupferstichkabinett acquisition registers](https://www.smb.museum/museen-einrichtungen/kupferstichkabinett/sammeln-forschen/erwerbungsbuecher/) cover the museum. I could not verify a separate inventory for Sammlung Soldan.

### Maintaining access links

Use `pid` for the catalogue record and optional `coverage` for partial holdings. Under `editions`, map each label to an HTTPS URL. Under `dnb`, map each label to the quoted DNB identifier, preserving leading zeros. If a digital edition also supplies the existing evidence URL, label both roles and use the identical URL so it renders once. The build checks verify source keys, rendered links, Gilly records, DNB identifier formats and inventory fragments. They run offline and do not test external availability.

## Follow-up review

The [bibliography](../sources.html) has one alphabetical literature list with **79 printed entries and 37 AI-assisted additions**. The additions identify all 35 short forms previously marked `unlisted`, plus the online AKL and the 1995 book by Häberle. Both have distinct counterparts in print. The printed citations, page numbers, archive entries and abbreviation expansions are unchanged.

I compared the 116 flagged occurrences with the surrounding notes, fuller citations elsewhere in the catalogue, and publisher records, library catalogues, finding aids, scholarly references or digitised editions. The review identifies works and editions. It does not establish that every quotation, page or entry number is correct. For example, the bibliography compiled by Marie-Luise Spieckermann in the [volume edited by Bernhard Fabian](https://www.fritz-thyssen-stiftung.de/cms/wp-content/uploads/2018/01/Jahresbericht-1984_1985.pdf#page=71) spans both cited pages. I could not independently check entry 133 on p. 281.

The review log retains all the original columns, including `status`, the initial decision. Use `outcome` for the latest assessment. The new `source` column gives the linked key, `finding` explains the decision and `evidence` lists supporting records separated by ` | `. Filter `outcome` to see the cases left open.

| Outcome | Occurrences | Meaning |
| --- | ---: | --- |
| `verified` | 94 | The reference identifies the work or edition. |
| `qualified` | 19 | The work is identifiable, with a variant name, supplied date, differing pagination or another discrepancy recorded in the finding. |
| `unresolved` | 3 | The available evidence does not settle the edition or the intended reference. |

### Decisions and exceptions

- **Short forms.** The 89 unlisted occurrences now link to 35 entries. ADB and NDB link to their respective series, ALZ includes its *Intelligenzblatt*, and Octavo 18 spells out the archive it calls BDA. [DBIS](https://dbis.ur.de/BSB/resources/4844) uses DBA. For articles in edited books the source names the contribution and the host volume. For Böttiger, Dalberg and Moritz I checked the book described in the item against the cached Göttingen or Munich IIIF metadata.
- **Editions.** The references in Octavo 84 identify the [online AKL](https://dbis.ur.de/ZIKG/resources/4999). Folios 4 and 7 specify the [1995 Tübingen book](https://ediss.sub.uni-hamburg.de/bitstream/ediss/3930/2/Dissertationsschrift.pdf#page=157). Their links are separate from the printed AKL and Häberle’s 1994 Freiburg dissertation. In the Piranesi essay, [Höper’s exhibition catalogue](https://ci.nii.ac.jp/ncid/BA44779830) has Ostfildern-Ruit as its imprint and Stuttgart as its exhibition venue.
- **Dates and pages.** The identification of Trauzettel follows the essay citation in Octavo 91c, note 1. The [Berlin library record](https://www.bgbm.org/de/neuerwerbungen-seit-2001/neuerwerbungen-november-2015) and [Gartenreich](https://gartenreich.de/de/publikationen) date the symposium volume to 1997. I retained the short label “Trauzettel 1996” and flagged the year. [Décultot’s own bibliography](https://schriftkultur.uni-halle.de/files/2020/12/Publikationsliste.Decultot.Stand-02.01.2021.pdf#page=10) and Octavo 48 agree on pp. 211–225. The [publisher](https://doi.org/10.1524/9783050057125.211) includes p. 226.
- **Abbreviated citations.** All eight unnumbered “Philipp 1997” references in Octavos 33–34, 58 and 61 fit [*Um 1800*](https://books.google.com/books/about/Um_1800.html?id=fMjl3PRcoKgC). None of their page numbers are in the article. Quarto 7 follows Octavo 7 in bibliography order. The latter ends with Evers/Thoenes I. The reference “Ebenda II” in Quarto 7 concerns Rivius’s *Vitruvius Teutsch*, for which [Stefan Bürger](https://archiv.ub.uni-heidelberg.de/artdok/8197/1/Buerger_Text_Bild_Beziehungen_in_der_Fachliteratur_2021.pdf#page=20) cites the same pp. 482–493.
- **Prices.** The [price checks](price-verification.csv) identify Heinsius 1793 in Folio 106 and Quarto 46–47. Quarto 59’s “Heinsius (1813)” now links to the set listed under 1812. The quotation is in [vol. 2](https://www.digitale-sammlungen.de/en/view/bsb10710848), col. 128, dated 1812. [Vol. 4](https://www.digitale-sammlungen.de/en/view/bsb10710850) bears the date 1813. The displayed heading and scan assessment retain the distinction.
- **Archival dates.** The [finding aid](https://archivdatenbank.gsta.spk-berlin.de/midosasearch-gsta/MidosaSEARCH/ii_ha_gd_abt_30_ii/xml/inhalt/GStA_ii_ha_gd_abt_30_ii_1_3.htm) identifies file 4 on optics and perspective. The [archive hierarchy](https://archive.spk-berlin.de/actaproweb/archive.xhtml?id=Klas++++e26b366b-de77-575a-9e8d-cb6625d16d1c) confirms the change of name in 1804. Seven notes retain the Word file’s reading “[ab 1894]” and their existing links.

### Still open

- **Octavos 53a and 53b.** Both editions of Heinsius list the 1791 work at three groschen. The undated headings remain unlinked. Both sets of scan targets remain available.
- **Octavo 148, note 7.** “Philipp 1997-2” remains linked to the explicitly named article. Page 234 falls outside both the printed bibliography’s pp. 173–180 and the [author’s pp. 173–182](https://www.ifag.uni-stuttgart.de/dokumente/publikationen-philipp.pdf#page=6). The placement of other lots in Folio 5–6 and Octavo 255 suggests *David Gillys Bibliothek* (Philipp 2000). Check the reprint for Bartels, no. 304 on p. 234, before changing the target.

### Link totals after review

I added 106 decisions to the link log. The 93 `addition` rows point to later entries, 12 `reviewed` rows point to printed entries, and one `heading` row covers Quarto 59. These changes add 110 links across 68 item pages because the Piranesi footnote appears on five pages. There are now **2,232 logged occurrences and 2,270 rendered links on 477 item pages**. I compared the rendered labels and destinations with the log, counting each shared essay on its member pages. Removing the source links from both versions of the YAML yielded identical catalogue and essay text.

## Transcription log

The original scan is `source_data/202612231015.pdf`. The local reading copy in `source_data/output/pdf/` keeps all twelve pages in sequence. I turned PDF pages 1, 2, 4, 6, 8, 10 and 12 through 180°, straightened tilted text, cropped facing pages and scanner margins, and added section bookmarks and printed page labels. I checked the rendered pages and verified that all twelve embedded scan images match the originals. The repository and site build exclude `source_data/`.

| PDF pages | Printed pages | Contents | Entries |
| --- | --- | --- | ---: |
| 1 | 41 | Instructions for reading the catalogue, retained in the PDF | — |
| 2–7 | 563–568 | Verzeichnis abgekürzter Literatur | 79 |
| 8–11 | 569–572 | Verzeichnis der ungedruckten Quellen (Archivalien) | 30 |
| 12 | 573 | Abkürzungen | 67 |

This is an AI-assisted transcription checked visually against the scan and compared with German OCR. I joined line wraps and divided words, retained historical spellings, and separated labels from their explanations. The keys are editorial identifiers. Keep them stable when making corrections. Each `pages` array gives the printed page or pages where the entry appears.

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

**Date discrepancy.** On p. 570 the reference for Abt. 30 II, Nr. 4 reads “[ab 1804]”. Five matching endnotes in the supplied Word file agree. Seven read “[ab 1894]”, in Folios 4, 8, 20–24, 39, 42, 54 and 89. See the archival finding above.

## Initial linking pass

The first pass logged 2,126 decisions and set aside 116 occurrences for review. Both logs use the item PID in `record`, or the collection ID for a shared essay. The `field` path uses zero-based array positions. The `note` column identifies a Markdown footnote. An occurrence number distinguishes repeated identical matches within the same field and note.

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
- The initial `structured` mappings covered the 1854 and 1893 Akademie catalogues, Rost 1786 and Heinsius 1793 and 1812. The follow-up review added the 1813 heading.

### Original review queue

| Status | Occurrences | Action |
| --- | ---: | --- |
| `held` | 19 | Left unlinked pending identification. Check the two Philipp 1997 titles, Häberle 1995 versus 1994, the online AKL, the Höper imprint, the Heinsius editions and the first note in Quarto 7. |
| `linked` | 8 | The explicit reference identifies a target, but a detail disagrees. Seven notes have the archival date conflict above. Octavo 148 cites Philipp 1997-2, p. 234, outside the article’s pp. 173–80. |
| `unlisted` | 89 | Left unlinked. These 35 distinct short forms, including Lammert 1964, ALZ, ADB and NDB, have no entry in the supplied lists. This is a list of candidates encountered during matching, not an exhaustive bibliography of every work mentioned in the prose. |

## Web addresses in footnotes

The [web address log](source-urls.csv) covers all 34 external links in 33 description footnotes across 32 items. The first pass turned these addresses into Markdown links with short labels. The subsequent check on 23 December 2026 updated 15 destinations and kept 19. The original URLs, including query strings and fragments, are in `original_url`. The access dates in the notes refer to the original addresses. The two structured URLs for a UdK holding and an analysis note are outside this check.

I requested each URL, followed redirects and compared the landing page or document with the citation. The `original_http` and `checked_http` columns record responses before and after the review. `original_landing` records the final address after a redirect. A successful response can still lead to a home page, login notice or unrelated search results. The regular site build checks the rendered labels and destinations in item pages and catalogue details without contacting external sites.

| Verification | Kept | Updated | Result |
| --- | ---: | ---: | --- |
| `verified` | 17 | 8 | The page or PDF contains the cited material. |
| `identifier` | 0 | 6 | Five Oxford biographies match the original article numbers and Crossref metadata. Wikidata supplies the [Britannica identifier](https://www.wikidata.org/wiki/Q701319#P1417). Automated requests to the publishers encountered access challenges. |
| `database` | 0 | 1 | In Octavo 18 the old proxy address for Meyer lacked a record ID. The replacement explicitly links to the [WBIS search](https://www.degruyterbrill.com/de/database/wbis/start). The database may require institutional access. |
| `challenge` | 1 | 0 | Octavo 84’s AKL search still forwards the Bylaert query. The publisher’s access challenge prevented verification of its results. |
| `no_match` | 1 | 0 | The ZVAB search in Octavo Anhang 34–38 returns no exact result. I found no archived copy of the offer for Leysser’s letter. |

The findings also flag differences in the source metadata. For example, the [Atzel entry](https://www.oberschwaben-portal.de/beitraege-detailansicht/atzel-seltener-azel-johann-jakob.html) gives 1816 as the year of death, the [Unzer article](https://www.deutsche-biographie.de/gnd117311235.html#adbcontent) belongs to ADB volume 39, and [Jeffares’s updated PDF](https://www.pastellists.com/Misc/Treatises.pdf#page=33) places the Günther extract on later pages. I retained the original readings.

## Maintaining links

Keep `literature` in alphabetical order by short label, ignoring case, accents, spaces and punctuation. Printed entries keep their `pages`. Later entries use `origin: editorial` and an `evidence` URL, with an optional English `note`. This displays an AI tag beside the label and identifies the addition in German in item tooltips. Record the evidence in the review log, link only the original wording, leave locators outside the link and add each occurrence to the link log.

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
