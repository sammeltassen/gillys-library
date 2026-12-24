# English translations

## Translator’s notes for readers

The 208 comments on individual works and three on collection introductions now appear under **Translator’s note** with an **AI** badge. The notes explain what the German original says, why the translation adopts a particular reading or where the evidence conflicts. The original highlights, priorities, categories, source checksums and review status remain unchanged. The edit adds no independent verification of the facts discussed in the notes.

Under **Research**, the [Translator’s notes](http://localhost:4000/?research=translator-notes) filter counts each record once, including works with a shared introduction. The 211 notes cover 181 records. Every note uses the same dotted underline. Priorities remain in the source YAML for editorial use. Old links with `translation-reviews=high` or `translation-reviews=normal` now select the combined filter. Compare the [coinage note in Octavo 93](http://localhost:4000/items/octavo-93/?lang=both#description), the [dates in Octavo 58](http://localhost:4000/items/octavo-58/?lang=both#description) and [Goethe’s parody](http://localhost:4000/items/klein-format-anhang-30/?lang=both#description). Earlier counts and review instructions below document the original translation batches.

## Quoted passages · 23 December 2026

The [quotation log](quotation-translations.csv) records the opening words of the passages revisited across 85 records. The edits cover 79 descriptions, 12 annotation fields and one research remark. Codex translated the quotations directly, using the wording supplied in the bibliography. The German manuscript data and their checksums remain unchanged. The English texts await human review.

The 63 longer extracts now appear as block quotations in both languages on item pages. Shorter excerpts read inline. Where the first translation paraphrased a passage and then repeated it in German, the English now gives the translated quotation with a shorter introduction. Titles and historical catalogue entries remain useful for identification in their original form.

The German descriptions use single line breaks between prose paragraphs. The site converts these to Markdown paragraph breaks for display only, preserving verse lines and indented footnote continuations. Together with the final section break in the coinage note, this restores 228 paragraph breaks across 175 descriptions. The English versions sometimes divide long passages further.

- [Octavo 93](http://localhost:4000/items/octavo-93/?lang=both#description) includes the complete coinage note, its underlined heading and both footnote calls. Check the comparison with Greek coins and the sentence about modern coinage against the manuscript slip.
- [Octavo 33–34](http://localhost:4000/items/octavo-33-34/?lang=both#description) includes Schiller’s assessment of Ramdohr in footnote 3. [Octavo 217–218](http://localhost:4000/items/octavo-217-218/?lang=both#copy-details) includes two extracts from Herodotus in the copy notes. Square brackets mark gaps and editorial additions.
- [Anhang Klein Format 30](http://localhost:4000/items/klein-format-anhang-30/?lang=both#description) preserves the eight lines of Goethe’s parody. The English prioritises the sense over the rhyme. [Octavo 119](http://localhost:4000/items/octavo-119/?lang=both#description) follows the German rendering of Sallust. The original view includes the Latin for comparison.

Ten new normal-priority questions bring the catalogue to 42 high-priority and 169 normal-priority questions. The former priority filters counted 60 and 136 records respectively, with 15 in both groups and 181 in either. The counts in the earlier logs describe those batches at the time.

### Editing quotations

Use Markdown `> ` at the beginning of each quoted line in the English `text`. Use a line containing only `>` for a paragraph break within a quotation. Inside a footnote, indent the quotation and any continuation by four spaces. Place footnote calls and page references with the passage they document.

In the same translation entry, list the first few words of each corresponding original quotation under `source_blockquotes`, without the opening double quote. Each phrase must identify one quoted passage in that field. The site uses these cues only for display. The English Markdown downloads preserve the block quotes, while JSON-LD uses plain text. The build checks compare the number of blocks in the two languages on every item page.

### Catalogue previews

The catalogue shows the first paragraph of each description. English and German can have different paragraph breaks. **Read more** links to the full description when another paragraph or block quotation follows. Footnote numbers link directly to the notes on the item page. A footnote alone does not trigger **Read more**.

MiniSearch indexes the full text in both languages, including the notes. Jekyll stores the rest of each description as plain text in `data-search-rest`, excluding review comments. The build checks compare each preview and its search text with the full description on the item page.

## Description retranslation · 23 December 2026

Codex (GPT-6) translated **500 descriptions and their 481 footnotes** afresh from the German, working sequentially in 48 batches. These English texts replace every description drafted with OPUS-MT. They are AI translations awaiting human review.

The [description log](description-retranslation.csv) has one row per record, in batch order. Each row gives the PID, the German source checksum, the footnote count, the number of questions at each priority and a link to compare the two languages locally. The numbered groups run from shorter entries to longer essays. All belong to the `direct` batch in [translation provenance](../_data/translations/en/provenance.yml).

### Scope and editorial decisions

- The original `catalogue` batch grouped several translation methods together. The [first translation log](#translation-and-checks) identifies 26 descriptions already translated directly. These cover the 24 works in the Piranesi, Vitruvius and Winckelmann groups, Folio 1–3 and Folio 10. Those descriptions, the eight pilot descriptions and all four shared introductions remain unchanged. Fourteen records have no German description. Other fields and the German data were left intact.
- Translated the prose and explanatory notes using the [English reference style](#english-references) below. Retained literal titles, inscriptions, quoted entries, shelfmarks and qualifications. Where a quotation needs explanation, the English gloss is separate from the quoted wording. Where the bibliography proposes a correction to a historical catalogue, the transcription and the proposed correction remain distinct.
- Reassessed the earlier 168 questions on these descriptions. Removed prompts based on the earlier model’s confidence or sentence length. The 121 current CriticMarkup comments identify specific readings, attributions, dates or translation choices to check. All 14 previously high-priority passages still have comments. Three now have normal priority, covering the title of a Prussian office in Octavo 19–24, a periodical title in Octavo 99 and a quotation boundary in Folio 59–62.
- Checked the 500 source hashes, all footnote labels and references, and all 530 links to records, sources and external resources. Checked dates against the German and restored the omitted life dates of engraver Georg Conrad Bodenehr in [Folio 93](http://localhost:4000/items/folio-93/?lang=both#description). Verified that the remaining English fields match the previous data. These checks do not establish the historical accuracy of the manuscript.
- Built the site with Jekyll and ran `scripts/check_item_json.rb` successfully. Matched each row in the new log to its rendered description, English footnote anchors, tooltip questions and clean JSON translation. Counted the review priorities on all 548 generated item pages.

### Review after retranslation

The first two columns of figures cover the 500 new descriptions alone. The catalogue filters at that stage also included other fields and shared introductions. A question on a shared introduction counts once but appears on each member record.

| Priority | New questions | New descriptions with a question | All questions | Records in the catalogue filter |
| --- | ---: | ---: | ---: | ---: |
| High | 23 | 23 | 39 | 60 |
| Normal | 98 | 91 | 159 | 135 |
| Either | 121 | 111 | 198 | 180 |
| Both | | 3 | | 15 |

Examples to compare in **Both** mode include the unnamed collaborator in [Octavo 78](http://localhost:4000/items/octavo-78/?lang=both#description), the identification of the engraver in [Folio 19](http://localhost:4000/items/folio-19/?lang=both#description), the conflicting dates for Sulzer’s edition in [Octavo 37–40](http://localhost:4000/items/octavo-37-40/?lang=both#description) and the historical imprints in note 10 of [Octavo 91c](http://localhost:4000/items/octavo-91c/?lang=both#description).

The [earlier work log](translation-log.csv) and [original review queue](translation-review.csv) document the first drafts. Use the comments in the English YAML for current questions and the [editing instructions](#editing-a-review) to resolve them.

## Initial catalogue translation · 23 December 2026

All 548 catalogue records have English text. All 534 descriptions and four shared introductions have translations. The 14 records without a description have translations of their available notes. The original catalogue and collection data are unchanged. **Every English passage still awaits human review.**

- The [work log](translation-log.csv) has one row per record and introduction. It gives the batch, translated field paths, number of footnotes, number of review flags and a local comparison link. Numeric path components start at zero. Each passage in [items.yml](../_data/translations/en/items.yml) and [collections.yml](../_data/translations/en/collections.yml) also records its own source checksum.
- The [original review queue](translation-review.csv) listed 248 checks across 179 records and introductions, including 33 high-priority checks. Each row gives the ID, field, reason and a German excerpt. Repeated IDs can refer to different passages. The [pilot notes](#work-log-and-review-queue) below cover the earlier batch separately.
- A flag can indicate an uncertain reading in the manuscript, a translation choice or a passage selected for a second reading. The queue is a starting point for review. Unflagged text still needs checking.

### Inline reviews · 23 December 2026

The first pass added all 248 questions to the English YAML in CriticMarkup. The 245 item notes and three collection notes covered 205 fields and introductions. Each highlight marks the words in question or the start of a longer passage. Notes about footnotes appear in the footnotes themselves. The two CSV files preserve the original batch and German excerpts. The inline comments determine which reviews appear on the site.

Open an item in **English** or **Both** and hover over, tap or focus a highlighted phrase. A dotted blue underline marks every note. A closed section containing a note says **Translator’s notes**. The listing shows notes for the fields included in Details. Open the full item for collection introductions, prices and catalogue references.

The former **Translation reviews** facet counted distinct records for each priority. Each member of a collection shares the introduction’s notes. These are the counts when the comments were added.

| Catalogue filter | Questions | Records |
| --- | ---: | ---: |
| High priority | 33 | 51 |
| Normal priority | 215 | 160 |
| Either priority | 248 | 194 |
| Both priorities | | 17 |

#### Editing a translator’s note

Pair a CriticMarkup highlight with a comment on the same line in the English `text` value. For example, the extent in [Quarto 49](http://localhost:4000/items/quarto-49/?lang=both#bibliography) reads

```yaml
text: |-
  {==no text==}{>>high | interpretation | The German “o. T.” may stand for “ohne Text” (without text) or “ohne Titel” (without a title). The translation follows the first interpretation.<<}
```

Use `high` or `normal`, a short category and a plain-text explanation for the reader, separated by ` | `. Highlight plain words outside Markdown links, formatting and footnote labels. To flag a note, mark its wording after the definition label. Keep the two pairs of braces adjacent. The build rejects malformed pairs. A note may remain useful after a human has reviewed a translation.

To remove a note, replace the entire pair with the accepted wording. Only mark a passage `reviewed` after checking the whole passage and its footnotes. Record the decision here. Rebuilding updates the filter and tooltips. Search, JSON-LD and translation downloads use the underlying text without translator’s notes.

### Coverage

| Passage | Added | Total including pilot |
| --- | ---: | ---: |
| Catalogue records | 540 | 548 |
| Descriptions | 526 | 534 |
| Imprints with edition information or notes | 250 | 256 |
| Extent | 144 | 145 |
| Illustrations | 125 | 126 |
| Binding | 146 | 147 |
| Ownership | 149 | 150 |
| Annotations | 103 | 104 |
| Remarks | 446 | 453 |
| Other details | 55 | 57 |
| Identification notes | 5 | 5 |
| Index cross-references | 2 | 2 |
| Catalogue references | 511 | 517 |
| Price references | 211 | 214 |
| 1801 title transcriptions with translated notes | 4 | 4 |
| **Item fields** | **2,677** | **2,714** |
| Shared collection introductions | 3 | 4 |
| **Footnotes embedded in the fields and introductions** | **587** | **603** |

The 286 other imprints consist of bibliographic data left in their existing form, such as a place, publisher and date. The book titles, handover titles and 1801 transcriptions remain in their original languages. Where the 1801 text carries a footnote, both modes show the same transcription, with the note in the selected language. These five footnotes belong to [Octavo 99](http://localhost:4000/items/octavo-99/?lang=both), [Octavo 19–24](http://localhost:4000/items/octavo-19-24/?lang=both), [Octavo 177–178](http://localhost:4000/items/octavo-177-178/?lang=both) and [Octavo 169](http://localhost:4000/items/octavo-169/?lang=both). Expand **Catalogues and holdings** to compare them.

### Translation and checks

1. Compared the pilot coverage with the German fields, including repeated copy notes, catalogue entries and price references. Kept the pilot passages unchanged. In ten handover records a paragraph follows a footnote definition in the source. In English that paragraph stays in the body and the definition follows it.
2. Translated the three remaining introductions and the 24 descriptions in those collections directly from the manuscript, along with Folio 1–3 and Folio 10. Used a local German–English OPUS-MT model to draft other descriptions, with protected citations and targeted revisions. The local model was the CTranslate2 conversion `michaelfeil/ct2fast-opus-mt-de-en` at revision `15c30dc2a16096cfc56ae2100d921e2b1df25bd6`. The site serves static text and needs no translation service.
3. Applied consistent translations to repeated phrases in bindings, provenance, catalogue citations and prices. Translated additional notes and contextual passages individually. Retained literal inscriptions, quoted entries and bibliographical titles. Normalised punctuation around some incomplete quotations in English and flagged the boundaries.
4. Compared references, footnotes, emphasis, dates, prices and names against the German. Corrected draft errors including displaced centuries, translated surnames, lost variant titles and confusion between engravers and etchers. Long sentences, specialist vocabulary and less reliable draft passages are among the review samples. The original researchers’ claims have not been independently fact-checked.
5. Checked source hashes, coverage and the rendered English and German versions, including links, heading tags, footnotes, the JSON and YAML exports and the language-tagged descriptions in JSON-LD.

### Priority examples

| Compare | Check |
| --- | --- |
| [Octavo 78](http://localhost:4000/items/octavo-78/?lang=both#description) | A name is missing before the dates 1751–1829. The English draft marks the gap in brackets. |
| [Folio 73](http://localhost:4000/items/folio-73/?lang=both#bibliography), [Folio 115](http://localhost:4000/items/folio-115/?lang=both#bibliography) and [Quarto 49](http://localhost:4000/items/quarto-49/?lang=both#bibliography) | Does *o. T.* mean without text or without a title? The draft uses “no text”. |
| [Quarto 4–5](http://localhost:4000/items/quarto-4-5/?lang=both#description) and [Quarto 7](http://localhost:4000/items/quarto-7/?lang=both#description) | The Rivius translation is dated 1547 and 1548 respectively. Each draft preserves its source. |
| [Octavo 217–218](http://localhost:4000/items/octavo-217-218/?lang=both) | Check the boundary of the handwritten Herodotus excerpts and the family relationship stated in the note on the engraver. |
| [Piranesi](http://localhost:4000/items/folio-32/?lang=both#collection), [Vitruvius](http://localhost:4000/items/folio-36/?lang=both#collection) and [Winckelmann](http://localhost:4000/items/quarto-23/?lang=both#collection) | Review the translated critical quotations, the manuscript’s historical statements about Fano and the terminology of antiquarian offices. |

## Pilot · 23 December 2026

The pilot contains 37 translated fields and notes from eight records and one shared collection introduction. All 38 translations are AI-generated drafts awaiting human review. The 16 translated footnotes are included in their parent fields.

The German source is the catalogue’s transcription of Michael Bollé and María Ocón Fernández’s research manuscript for *Die Büchersammlung Friedrich Gillys* (2019). The pilot leaves [the records](../_data/index.yaml), [the introductions](../_data/collections.yml) and [the printed glossary](../_data/sources.yml) unchanged. It does not attempt to reconcile factual discrepancies with other sources.

### Work log and review queue

The links open a comparison on the local Jekyll site. With JavaScript disabled, select **Both** on the page.

| Example | Fields translated | Review notes |
| --- | --- | --- |
| [Folio 5–6](http://localhost:4000/items/folio-5-6/?lang=both) | 10 · imprint, description, extent, illustrations, binding, ownership, annotations, remarks, other details and Rost’s price. Six footnotes. | The inscription counts 43 engravings and the illustration field lists 33 plates for volume 1. Both readings are preserved. The initials “V. E.” and the binding abbreviation “halb. Ergz.” are unresolved. Check the reading of “1. Fol. Band” in the 1810 purchase record. The original quotation accompanies the gloss. |
| [Folio 43](http://localhost:4000/items/folio-43/?lang=both) | 4 · description, remarks and two Academy catalogue references. | Keep “probably” and the uncertain volume identification. Check the unmatched bracket in the 1854 reference. The English wording introduces the quoted entries and normalises quotation marks. |
| [Quarto 70](http://localhost:4000/items/quarto-70/?lang=both#description) | 3 · description with one footnote, remarks and Heinsius’s price. | The note expands ALZ and distinguishes columns from pages. The price concerns a Vienna edition. The imprint names Lemberg. |
| [Octavo 26](http://localhost:4000/items/octavo-26/?lang=both#description) | 7 · imprint, description with four footnotes, other details and four catalogue references. | Check “issue” for *Heft*. Footnote 2 retains the manuscript’s unexpected “December 1899”. The quoted shelfmark SRK 0417 and the site’s current RK 0417 remain distinct. The panorama attribution follows the authors. |
| [Octavo 168](http://localhost:4000/items/octavo-168/?lang=both#bibliography) | 3 · imprint with one footnote, description and remarks. | The online catalogue evidence for the presumed first and second editions is tentative. The statement about Leiden reflects the researchers’ findings at the time. |
| [Palladio](http://localhost:4000/items/folio-53/?lang=both#collection) | 1 · shared introduction, including the list of four books. | Review “building types” for *das Typisierende*. The Italian subtitle is quoted. The last sentence now refers to the collection displayed beneath the text. |
| [Folio 53](http://localhost:4000/items/folio-53/?lang=both#description) | 3 · imprint, description and remark. | The manuscript says *verlagert*, translated as “Moved elsewhere”. The claim about the first edition outside Italy is the researchers’ wording. |
| [Folio 52](http://localhost:4000/items/folio-52/?lang=both#description) | 4 · imprint, description, remark and price with three footnotes in total. | The dating of the first London volume remains qualified. The price of 60 livres applies to the 1726 Hague edition. |
| [Folio 48–49](http://localhost:4000/items/folio-48-49/?lang=both#description) | 3 · imprint, description with one footnote and remark. | The possible 1742 imprint has no stated place. The assessment of Ware’s translation reflects the authors’ view. |

### Changes after the first review · 23 December 2026

The initial batch included five records and the Palladio introduction. Added the three individual Palladio records and used a single sticky switch for the entire page. Changed the final sentence of the English introduction to “This collection presents the editions in chronological order.” The German text retains the original comparison with alphabetical order.

Changed the language label to **German**. In English mode the short **AI** tag follows the field label or heading. In comparison mode it follows **English** above each translation. The German text carries no translation tag. All AI tags now have contextual tooltips on hover and keyboard focus, using the same presentation as source references. The tags link to the corresponding explanation on the About page.

## English references

The catalogue uses a house style informed by the [University of Chicago’s notes and bibliography examples](https://www.chicagomanualofstyle.org/turabian/turabian-notes-and-bibliography-citation-quick-guide.html). We keep explicit locator labels, including *p.* and *pp.*, to distinguish pages from catalogue numbers, columns, leaves and notes. The bibliography’s existing short author–year labels continue to link to full citations.

- Use the singular for one locator and the plural for ranges or lists. Examples include *vol. 3, no. 206 (July 1793), cols. 125–28*, *p. 231, nos. 230 and 231*, *pp. 287–90*, *fol. 31v* and *p. 46, n. 29*. Capitalise an abbreviation at the start of an imprint. Use an en dash in a range.
- Use full words in running prose. The [glossary](../_data/translations/en/glossary.yml) records the citation abbreviations under `reference_forms`. Keep source titles, archival identifiers and transcribed catalogue entries intact.

## Editorial practice

- Use British English. Keep expressions of probability, reservations, historical prices, shelfmarks, references, dates and number ranges. Preserve the wording of titles and catalogue entries. Translate quoted prose, including substantive handwritten notes, and retain indications of missing or uncertain text.
- Expand ordinary abbreviations in context. The [English glossary](../_data/translations/en/glossary.yml) covers all 67 abbreviation keys and adds recurring terms. It guides translators. Translation choices are saved in the English data. No automatic substitution runs on the manuscript at build time. For example, *Blatt* may mean a leaf or a sheet, and *verm.* in an edition statement can mean *vermehrt*.
- Keep Markdown links to publications, archives, other works and external sources. Omit links to the German abbreviation list in English, including on expanded names such as Ober-Bau-Deputation and Berlin University of the Arts. The German links remain intact.
- Preserve the original Markdown footnote labels in the translation file. Rendering prefixes the English labels with `en-` so both versions have independent notes and backlinks, and existing German anchors keep working.
- Record a human review by setting `review_status` to `reviewed` for the individual passage and adding a dated entry to this log. Keep `origin: ai` and the batch ID. A changed German source needs a fresh comparison.

## Data and maintenance

The [item translations](../_data/translations/en/items.yml) use the stable `pid`, then the manuscript field name. [Collection translations](../_data/translations/en/collections.yml) use the collection ID. Each leaf holds Markdown in `text`, its origin, review status, [batch](../_data/translations/en/provenance.yml) and the SHA-256 digest of the parsed source string, including whitespace. In price and catalogue references, hash just the original `text`. For repeated notes, add one translation per source value. The generator matches by digest within that field and restores manuscript order.

To calculate a digest, select the exact YAML value. For example, this prints the hash for the imprint and footnote in Octavo 168.

```sh
bundle exec ruby -ryaml -rdigest -e '
  item = YAML.safe_load_file("_data/index.yaml").find { |record| record["pid"] == "octavo-168" }
  puts Digest::SHA256.hexdigest(item.fetch("publisher"))
'
```

[The generator](../_plugins/translations.rb) excludes stale translations from HTML, JSON-LD and downloads and prints a warning. A missing translation leaves the original visible. Check the changed source and update the translation before replacing the digest. Missing footnotes, altered reference targets or invalid provenance stop the build.

- The sticky item switch applies to the whole record, including any collection introduction. The listing offers the same switch inside Details. Native radio buttons and CSS provide the switch without JavaScript. Older browsers without CSS `:has()` show both texts.
- JavaScript reads `?lang=en`, `?lang=de` or `?lang=both`, synchronises listing controls and remembers explicit choices in local storage when available. MiniSearch indexes both versions of descriptions, imprints and copy notes available in the listing. The language facet still describes the historical publication.
- [Open data](http://localhost:4000/about/#open-data) offers separate [JSON](http://localhost:4000/data/translations-en.json) and [YAML](http://localhost:4000/data/translations-en.yml) files with the glossary and provenance. The existing catalogue downloads retain the original fields. Translated items have a pair of language-tagged description values in JSON-LD. Other items keep their existing description format.

## Verification

Run the [standard build and checks](../README.md#run-locally) after editing. Restart a running Jekyll process after changing a Ruby plugin. The checks cover translation controls, attribution links, source links, footnote targets and backlinks, language-tagged descriptions, the glossary and both downloads.

For the full catalogue, Chrome tests exercised the three language modes on 12 item pages at widths from 320 to 1180 pixels. These included the new collections, a record without a description, and 1801 title notes. Tests also covered searching in both languages and switching languages without JavaScript in the Folio 36 record and Octavo 19–24 listing.

During the pilot, Chrome tests exercised all eight pages in English, German and comparison mode at widths from 320 to 1180 pixels. Separate checks covered reading the imprint, collection and listing with JavaScript disabled, restoring the preference, sharing a comparison link, German and English search terms and a non-pilot record. In-memory source edits also tested stale passages, inserted notes, reordered catalogue references and a broken cross-reference.
