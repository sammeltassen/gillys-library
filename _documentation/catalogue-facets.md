# Indexing the catalogue

Each of the 548 records in [the catalogue](../_data/index.yaml) has a separate `analysis` block. These are AI-assisted editorial additions made for this website. The transcribed values and the researchers’ original fields have been preserved. The changes for an individual book can be reviewed below its `pid` and `index`. Edit the block directly when a better identification becomes available.

## Coverage

| Field | Records | How to read the values |
| --- | ---: | --- |
| `languages` | 548 | 512 with one identified language, 26 with several and 10 sets of plates without text |
| `subjects` | 548 | One or more English tags, drawn from 96 distinct terms |
| `contributors` | 522 | 493 distinct names, including people and corporate bodies. 96 entries have several contributors. |
| `year_ranges` | 541 | 484 single years, 50 continuous spans and 7 records with separate dates or periods |
| `note` | 30 | Short explanations of uncertain dates, edition choices and language assignments, with an optional `note_source` link |
| `udk_note` | 2 | [Shelfmark reviews for Octavo 26 and Quarto 94–95](udk-holdings.md#octavo-26). The holdings filter counts each record with a `udk` value once. Search includes the manuscript form as well. |

## Editorial decisions

**Languages.** The language codes and English subject tags reflect a record-by-record review of the identified titles, imprints, research descriptions and remarks. The language is that of the edition attributed to Gilly. A translated edition is indexed in the target language. Parallel texts, language-learning works and multilingual captions can have more than one code. Record 211 has plates with captions in Italian, French and Latin. Record 271 appears to have consisted of the plates alone. Record 97 (Folio 105) changed from `und` to `zxx` on review of the 1801 description “blos Kupfer”.

The codes use ISO 639 two-letter forms where available, with `grc` for Ancient Greek, `und` for undetermined language and `zxx` for material without linguistic content. The last two are editorial assessments for some unverified groups of prints. See [the label table](../_data/metadata.yml). The assignments have not been independently checked against every surviving copy.

**Subjects.** The tags cover topics, places, forms and genres. Architectural works can have both a general tag such as Architecture and a narrower one such as Architectural orders. Geographic terms describe the subject of the work. Printing places alone do not qualify. These tags are local access terms without authority identifiers. Review them as interpretations, particularly for anonymous works and titles supplied in brackets.

**Contributors.** The index separates names divided by slashes, removes role markers for grouping and reconciles some supplied names and spelling variants. For example, records 59 and 312 share one Böttiger heading, and 98 and 99 group the French and German versions of Choiseul-Gouffier’s travels. The original credit remains visible with roles and qualifications. An empty list covers 13 anonymous entries and 13 with no named credit. The facet makes no claim that every contributor was an author or that similarly named people have been fully disambiguated.

**Years.** The year ranges follow the imprint in `publisher`, with abbreviated endings expanded and exceptional dates checked against the research notes. A date taken from a linked digital edition could refer to a different edition. A year in a sale description, a price quotation or a later catalogue is likewise insufficient on its own.

- Pairs are inclusive. `[[1764, 1764]]` is one year. A period matches when it overlaps at least one pair. Sorting uses the earliest start and puts undated works last in both directions.
- Record 4 has alternative editions in 1753 and 1755. Record 91 has separate volumes dated 1769 and 1797. Neither matches a year strictly between its two dates. Records 361, 362, 438, 469 and 475 also have separate periods.
- For incomplete sets, use the dates of the volumes in the reconstruction when known. Records 84, 118, 255, 277 and 420 explain the limits in their notes. Approximate, supplied and tentative dates remain visible in the imprint. The filter uses the stated estimate.
- Folio 68 (record 153) changed from undated to 1671–1677. The bibliography gives “after 1657” for Falda’s second volume. [Aloisio Antinori’s study of Carlo Fontana and print publishing](https://accademiasanluca.it/uploads/CARLO_FONTANA_fb60c8927f.pdf#page=150) narrows the interval using the dedication to Cardinal Camillo Massimo and the volume’s appearance in De Rossi’s 1677 catalogue. This dates publication of the volume. Gilly’s particular impression remains unidentified.
- Folio 76 (record 146) changed from undated to 1765–1774. The research description places three editions of Dumont’s work in this interval. The 1801 entry gives no year, so the linked Weimar copy dated 1774 cannot establish Gilly’s edition.
- Records 109, 424 and 544–548 have empty date lists. All seven appear with an unrestricted period. **Publication year → No publication date** (`?year=undated`) shows only undated works. Clearing it restores the previous period.
- The dates of records 448 and 506 follow the imprints in the bibliography. The notes flag the discrepancies with [STCN 333970810](https://data.cerl.org/stcn/333970810) and [STCN 100531393](https://data.cerl.org/stcn/100531393) for later review.

## Copy details in Research

**Surviving copies** (`?research=surviving`) selects the 141 records with a `udk` shelfmark and no `replacement_or_other_collection` flag. These match the black headings in the manuscript. Older links using `?research=highlight` select the same records.

**Replacements or copies from other collections** (`?research=replacement`) selects all 11 entries with the asterisk defined in the foreword (5.1). All 11 have shelfmarks, including the later issue at Octavo 26. Filtering by `?inventories=udk&research=replacement` returns the same 11 records. The two copy status options together return 152 records with **Match any** and none with **Match all**.

**With inscriptions or annotations** (`?research=annotations`) matches 103 records with one or more entries in `annotations`. **With illustration details** (`?research=illustrations`) matches 126 records with descriptions in `illustrations`. **Match any** returns 140 records and **Match all** returns 89.

The 21 records with just a dash in `illustrations` display “No details given in the bibliography”. They do not count towards the illustration filter. A missing value or dash gives no basis for concluding that the book lacked illustrations. Mentions in titles, image previews and IIIF annotations do not affect either filter.

## Display and verification

The year, language, subject and contributor links on an item page open the corresponding catalogue filter. Query parameters are `from`, `to`, `language`, `subject` and `author`. The two text filters within the longer lists narrow the available choices. The main search includes subjects and contributor names. Without JavaScript, the static list, item metadata, notes and data downloads remain readable.

Catalogue **Details** and **Copy and research notes** on item pages share the same rows for orientation, extent, illustrations, binding, ownership, annotations, remarks, other details and bibliography cross-references. English labels accompany the original wording. Item pages also give copy status, source and identification details, host volumes, variant transcriptions, catalogue entries and historical prices where available. Of 209 records with populated price references, two have only an unpriced citation. The site omits empty catalogue and price citations. The structured currency breakdowns and internal reference keys remain in the catalogue downloads.

JSON and CSV carry the full analysis. Item JSON-LD uses `keywords` for subjects and `inLanguage` for identified languages. It keeps the existing conservative publication and authorship rules. The facet index is never used to turn an editor into an author or a possible date into an exact publication date.

Run `bundle exec jekyll build` and `bundle exec ruby scripts/check_item_json.rb` to check the ranges, labels, links, 598 item footnotes, JSON-LD, downloads and IIIF collection.
