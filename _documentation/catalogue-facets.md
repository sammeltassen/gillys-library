# Indexing the catalogue

Each of the 548 records in [the catalogue](../_data/index.yaml) has a separate `analysis` block. These are AI-assisted editorial additions made for this website. The transcribed values and the researchers’ original fields have been preserved. The changes for an individual book can be reviewed below its `pid` and `index`. Edit the block directly when a better identification becomes available.

## Coverage

| Field | Records | How to read the values |
| --- | ---: | --- |
| `languages` | 548 | 512 with one identified language, 26 with several and 10 sets of plates without text |
| `subjects` | 548 | One or more English tags, drawn from 96 distinct terms |
| `contributors` | 522 | 493 distinct names, including people and corporate bodies. 96 entries have several contributors. |
| `authorship` | 59 | 46 works under Anonymous, including 33 with named contributors, and 13 under Unknown author |
| `year_ranges` | 541 | 484 single years, 50 continuous spans and 7 records with separate dates or periods |
| `publication_places` | 538 | 91 distinct places. 500 records list one place, 35 list two and 3 list three. |
| `note` | 35 | Short explanations of dates, places, edition choices and language assignments, with an optional `note_source` link |
| `udk_note` | 2 | [Shelfmark reviews for Octavo 26 and Quarto 94–95](udk-holdings.md#octavo-26). The holdings filter counts each record with a `udk` value once. Search includes the manuscript form as well. |

## Editorial decisions

**Languages.** The language codes and English subject tags reflect a record-by-record review of the identified titles, imprints, research descriptions and remarks. The language is that of the edition attributed to Gilly. A translated edition is indexed in the target language. Parallel texts, language-learning works and multilingual captions can have more than one code. Record 211 has plates with captions in Italian, French and Latin. Record 271 appears to have consisted of the plates alone. Record 97 (Folio 105) changed from `und` to `zxx` on review of the 1801 description “blos Kupfer”.

The codes use ISO 639 two-letter forms where available, with `grc` for Ancient Greek, `und` for undetermined language and `zxx` for material without linguistic content. The last two are editorial assessments for some unverified groups of prints. See [the label table](../_data/metadata.yml). The assignments have not been independently checked against every surviving copy.

**Subjects.** The tags cover topics, places, forms and genres. Architectural works can have both a general tag such as Architecture and a narrower one such as Architectural orders. Geographic terms describe the subject of the work. Printing places alone do not qualify. These tags are local access terms without authority identifiers. Review them as interpretations, particularly for anonymous works and titles supplied in brackets.

**Contributors.** The index separates names divided by slashes, removes role markers for grouping and reconciles some supplied names and spelling variants. For example, records 59 and 312 share one Böttiger heading, and 98 and 99 group the French and German versions of Choiseul-Gouffier’s travels. The original credit remains visible with roles and qualifications. An empty list covers 13 anonymous entries and 13 with no named credit. The facet makes no claim that every contributor was an author or that similarly named people have been fully disambiguated.

**Anonymous and unknown authors.** The optional `analysis.authorship` field adds a filter alongside the names in `analysis.contributors`. The two labels are never exported as personal names. The classifications refer to the work, including its original publication when the catalogue describes a later edition or translation. The contributor links can include editors or translators. A name in brackets alone is insufficient evidence of anonymity. For example, the title page of Octavo 51 explicitly names François Cointeraux.

| Evidence | Catalogue entries |
| --- | --- |
| The credit begins with *Anonym* | The 13 entries at bibliography positions 19–31, including the longer credit for Quarto 74 |
| The description, a footnote or a research remark mentions publication without a name | Folio 100, Quartos 41 and 43, Octavos 63, 68, 116, 151, 158, 220, 238 and 256, Anhang Octavos 43, 46, 70, 76, 86–91 and 110, Anhang Klein Format 11 and 13 |
| The bibliography supplies names and a digitized title page omits personal credit or uses a generic description | Quarto 39, Octavos 65, 72, 74, 75, 83, 99, 128, 142, 155 and 170, Anhang Octavos 47, 74 and 148–153 |
| No name supplied and no evidence of anonymous publication (`unknown`) | Folios 51, 71, 82, 83, 112 and 126, Quartos 49 and 58, Octavos 52 and 229, Klein Format 13, Anhang Klein Format 34 and 35 |

The title-page judgments are provisional. A name may appear elsewhere in a volume. Octavo 99 credits a society of scholars on the title page of the digitized volume. The bibliography gives the same collective credit for Gilly’s volume. The attribution of Octavo 170 is tentative, and the bibliography describes anonymous publication as probable for Octavo 151. References to anonymous reviewers, other books or a possible source text do not establish anonymous publication of the catalogued work.

**Years.** The year ranges follow the imprint in `publisher`, with abbreviated endings expanded and exceptional dates checked against the research notes. A date taken from a linked digital edition could refer to a different edition. A year in a sale description, a price quotation or a later catalogue is likewise insufficient on its own.

- Pairs are inclusive. `[[1764, 1764]]` is one year. A period matches when it overlaps at least one pair. Sorting uses the earliest start and puts undated works last in both directions.
- Record 4 has alternative editions in 1753 and 1755. Record 91 has separate volumes dated 1769 and 1797. Neither matches a year strictly between its two dates. Records 361, 362, 438, 469 and 475 also have separate periods.
- For incomplete sets, use the dates of the volumes in the reconstruction when known. Records 84, 118, 255, 277 and 420 explain the limits in their notes. Approximate, supplied and tentative dates remain visible in the imprint. The filter uses the stated estimate.
- Folio 68 (record 153) changed from undated to 1671–1677. The bibliography gives “after 1657” for Falda’s second volume. [Aloisio Antinori’s study of Carlo Fontana and print publishing](https://accademiasanluca.it/uploads/CARLO_FONTANA_fb60c8927f.pdf#page=150) narrows the interval using the dedication to Cardinal Camillo Massimo and the volume’s appearance in De Rossi’s 1677 catalogue. This dates publication of the volume. Gilly’s particular impression remains unidentified.
- Folio 76 (record 146) changed from undated to 1765–1774. The research description places three editions of Dumont’s work in this interval. The 1801 entry gives no year, so the linked Weimar copy dated 1774 cannot establish Gilly’s edition.
- Records 109, 424 and 544–548 have empty date lists. All seven appear with an unrestricted period. **Publication year → No publication date** (`?year=undated`) shows only undated works. Clearing it restores the previous period.
- The dates of records 448 and 506 follow the imprints in the bibliography. The notes flag the discrepancies with [STCN 333970810](https://data.cerl.org/stcn/333970810) and [STCN 100531393](https://data.cerl.org/stcn/100531393) for later review.

**Places of publication.** Use the places named or supplied in the bibliography’s `publisher` field, in imprint order. Keep the original text intact. A bookseller’s address, a place mentioned in the title or the location of a digitized copy is insufficient by itself. For instance, record 40 lists London as the place of publication and mentions booksellers in Edinburgh and Bath. Records 224 and 225 follow the bibliography’s correction of the 1801 entry to Altona.

- Use a single heading for spelling variants, with familiar English forms such as Rome, Venice and The Hague. Retain historical names such as Danzig and Königsberg. Add alternative spellings to `place_variants` in [the label table](../_data/metadata.yml) so readers can find the heading by typing a form such as *La Haye* or *Den Haag*.
- Keep Frankfurt am Main and Frankfurt an der Oder distinct. The former includes [*Francofurti*](https://rbms.info/lpn/f/) and the [Frankfurt and Leipzig imprint](https://opus.k10plus.de/frontdoor/deliver/index/docId/431/file/K10plus_Alte_Drucke.pdf#page=26). Keep Hamburg and Altona separate as they appear together in records 6 and 8.
- Record 89 gives [*Halae Magdeburgicae*](https://iiif.slub-dresden.de/iiif/2/339715952/manifest.json), a [Latin name for Halle an der Saale](https://rbms.info/lpn/h/). Record 141 follows the [Nordhausen catalogue’s identification of Hanau](https://nordhausen-wiki.de/images/7/73/Historische_Bibliothek_Nordhausen_Peter_Kuhlbrodt.pdf#page=67) for the 1611 Wechel edition. Record 342 follows the [title page](https://dbc.wroc.pl/Content/4104/PDF/004258.pdf#page=5) in listing Breslau, Hirschberg and Lissa.
- Count a place once per record, even when it occurs in multiple volumes. A record can match several places through a joint imprint or alternative editions. For record 361 the choices are London and The Hague. Record 362 gives London for one edition and no place for the other. Year and place filters apply to the whole record, so a match need not identify a particular edition.
- The heading describes the imprint and can be uncertain. See the notes on the [Pierre Marteau imprint](https://catalogue.bnf.fr/ark:/12148/cb122297814.public) at record 378 and the tentative Amsterdam identification at record 385, where the [BnF places the 1609 edition in Leiden](https://catalogue.bnf.fr/ark:/12148/cb38691330c).
- Records 109, 222, 336, 384, 424 and 544–548 have empty lists. **Place of publication → No place recorded** (`?place=unknown`) selects them. This includes the unpublished manuscript at record 384.

## Copy details in Research

**Surviving copies** (`?research=surviving`) selects the 141 records with a `udk` shelfmark and no `replacement_or_other_collection` flag. These match the black headings in the manuscript. Older links using `?research=highlight` select the same records.

**Replacements or copies from other collections** (`?research=replacement`) selects all 11 entries with the asterisk defined in the foreword (5.1). All 11 have shelfmarks, including the later issue at Octavo 26. Filtering by `?inventories=udk&research=replacement` returns the same 11 records. The two copy status options together return 152 records with **Match any** and none with **Match all**.

**With inscriptions or annotations** (`?research=annotations`) matches 103 records with one or more entries in `annotations`. **With illustration details** (`?research=illustrations`) matches 126 records with descriptions in `illustrations`. **Match any** returns 140 records and **Match all** returns 89.

The 21 records with just a dash in `illustrations` display “No details given in the bibliography”. They do not count towards the illustration filter. A missing value or dash gives no basis for concluding that the book lacked illustrations. Mentions in titles, image previews and IIIF annotations do not affect either filter.

## Display and verification

The links in **Bibliographic details** open catalogue filters for `author`, `place`, `from`, `to`, `format`, `language` and `subject`. Use `?author=anonymous` or `?author=unknown` for the two authorship filters. For example, `?author=anonymous&author=Anderson%2C+James&author-match=all` selects Octavo 63. Searching within the contributor, place or subject list narrows the available choices. The main search includes the original imprint, normalized place and contributor names, and subjects. Without JavaScript, the static list, item metadata, notes and data downloads remain readable.

**Content provider.** The searchable list combines the hosts and contributing institutions in [digital editions](../_data/digital.yaml). Each institution has one [provider key](../_data/content_providers.yaml) across both roles. Existing links such as `?provider=provider-ia` still work. Search accepts names and [common aliases](../_data/metadata.yml) such as *archive.org* and *BSB*.

Each catalogue record counts once per institution across all its identified editions. **Match all** applies to the whole record, so the selected institutions can be associated with different editions of that work. Unconfirmed editions contribute no matches.

For Octavo 64 the facet groups the Max Planck Digital Library with the Max-Planck-Institut für Wissenschaftsgeschichte. The edition retains both credits. Existing filter links for the host and for the former combined Dutch library label resolve to the institute and the University of Amsterdam respectively.

The [credit log](provider-credits.csv) records 69 new source-library credits and 44 corrections. It gives the previous key, the new key and the evidence from the cached IIIF manifests. The new credits cover 56 entries at the Münchener Digitalisierungszentrum, five e-rara entries, four Internet Archive entries, three Gallica entries and one Max Planck Digital Library entry. For the 44 Internet Archive mirrors, the holding institution in the summary agrees with the Munich manifest linked via `also_at`. These copies are credited to the libraries in Augsburg, Bamberg, Coburg or Regensburg. Munich remains a host. An unspecified library, a scanner or a collection code alone was insufficient for a new credit.

Catalogue **Details** and **Copy and research notes** on item pages share the same rows for orientation, extent, illustrations, binding, ownership, annotations, remarks, other details and bibliography cross-references. English labels accompany the original wording. Item pages also give copy status, source and identification details, host volumes, variant transcriptions, catalogue entries and historical prices where available. Of 209 records with populated price references, two have only an unpriced citation. The site omits empty catalogue and price citations. The structured currency breakdowns and internal reference keys remain in the catalogue downloads.

JSON and CSV carry the full analysis. Item JSON-LD uses `keywords` for subjects and `inLanguage` for identified languages. It keeps the existing conservative publication and authorship rules. The facet index is never used to turn an editor into an author or a possible date into an exact publication date.

Run `bundle exec jekyll build` and `bundle exec ruby scripts/check_item_json.rb` to check the ranges, labels, links, 598 item footnotes, JSON-LD, downloads and IIIF collection.
