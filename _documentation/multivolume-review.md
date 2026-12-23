# How much of each work can readers open?

22–23 December 2026 · [Record-by-record review](multivolume-review.csv) · [Additional IIIF manifests](multivolume-candidates.csv)

**55 records have apparent gaps in their linked volumes.** Another seven open on a different part from the one described. The 22 December candidate list includes 45 manifests for missing parts across 30 records, plus the requested volume for one of the seven mismatches.

The [23 December search](digital-editions-recheck.csv) added links for seven records in this review. Milizia’s three parts are represented, as are all three volumes of the Paris guide in a later edition. Merville still lacks volume 2 and Jombert lacks part 1. Both Panvinio records now have scans whose internal divisions need checking. One Berlin copy represents the six copies of *Lettres sur Dresde*.

The [Google Books library review](google-books-libraries.csv) located both volumes of Borch’s *Briefe* and Smith’s *Gallische Alterthümer* at the Austrian National Library. Vienna also supplies both volumes of the 1780 Amberg *Ilias*. The bibliography tentatively identifies another printing for Gilly.

## Folio 43

The [Heidelberg edition](https://digi.ub.uni-heidelberg.de/diglit/ercolano1757ga) has eight volumes. The catalogue already links the series homepage and opens two volumes directly in the viewer, [5, *Busti*](https://digi.ub.uni-heidelberg.de/diglit/ercolano1767bd5) and [6, *Statue*](https://digi.ub.uni-heidelberg.de/diglit/ercolano1771bd6). These are the two volumes on bronzes.

The [1801 entry and research notes](../_data/index.yaml#L6-L28) give a reason for that selection. The single lot mentions bronzes without a date or volume number. María Ocón Fernández considers it likely that Gilly owned **one** volume. The Academy catalogues describe all eight in 1854 (p. 122) and 1893 (p. 367). Those later holdings cannot establish which volumes were in Gilly’s library in 1801.

Keep the two bronze volumes prominent. If readers should be able to open the whole series directly, identify volumes 1–4 and 7–8 as related volumes. All six additional IIIF responses contained canvases. The bracketed 1757 in the bibliography is the start of the series. The two bronze volumes were published in 1767 and 1771.

## Examples with a specific next step

| Inventory record | Evidence in the current links | Additional scan |
| --- | --- | --- |
| Folio 5–6, *Ionian Antiquities* | The [1769 scan](https://archive.org/details/gri_33125011158744) covers the first part. | [Getty, part 2](https://archive.org/details/gri_33125010929129) |
| Folio 27–30, Houël | [Getty](https://archive.org/details/gri_33125009359197), [Gallica](https://gallica.bnf.fr/ark:/12148/bpt6k107640b) and Arachne open tomes I, II and III. | [Getty, tome IV](https://archive.org/details/gri_33125009359379) and [its IIIF manifest](https://iiif.archive.org/iiif/3/gri_33125009359379/manifest.json) |
| Quarto 33–35, Weinlig | [Dresden](https://digital.slub-dresden.de/id492943834) and [Internet Archive](https://archive.org/details/briefeuberromver01wein) both supply volume 1. | [Volume 2](https://archive.org/details/briefeuberromver02wein) and [volume 3](https://archive.org/details/briefeuberromver03wein) |
| Anhang Quarto 1–2 and 3–4, Homer | The 1793 *Iliad* and *Odyssey* each stop at song XII. | [Volume 2](https://www.digitale-sammlungen.de/en/view/bsb10215090) and [volume 4](https://www.digitale-sammlungen.de/en/view/bsb10215092) each supply songs XIII–XXIV. |
| Anhang Octavo 49–50, *Paullus Septimius* | [Internet Archive](https://archive.org/details/10045297bsb) and [Munich](https://www.digitale-sammlungen.de/en/view/bsb10045297) both give the first part. | [Munich, second part](https://www.digitale-sammlungen.de/en/view/bsb10045298) |
| Anhang Octavo 125, *Ardinghello* | The sale names volume 2. Both linked copies open with *Erster Band*. | [Munich, volume 2, Lemgo 1787](https://www.digitale-sammlungen.de/en/view/bsb10924871) |

## When counting links gives the wrong answer

- **Folio 52** has [both volumes in one Getty binding](https://archive.org/details/gri_33125009356631). For **Octavo 13**, the [Munich record](https://www.digitale-sammlungen.de/en/view/bsb10080874) is labelled part 1, but images 241 and 281 show the second sequence of pagination. The [other Munich copy](https://www.digitale-sammlungen.de/en/view/bsb11267549) records both sequences.
- **Folio 20–24** has five linked physical volumes. The [e-rara contents](https://www.e-rara.ch/zut/content/titleinfo/4859300) call the second part of the first volume *Tome second*. Heidelberg labels it 1.2.
- **Folio 59–62** needs closer comparison. Heidelberg separates [parts 1–6](https://digi.ub.uni-heidelberg.de/diglit/murr1777ga) from [part 7 and the two divisions of part 8](https://digi.ub.uni-heidelberg.de/diglit/murr1794ga). The bibliography describes a seventh part and a 63-page supplement. The equivalence of the supplement and the later part 8 remains open.
- **Anhang Octavo 73** illustrates two numbering systems. The [Munich manifest](https://api.digitale-sammlungen.de/iiif/presentation/v2/bsb11095885/manifest) explicitly equates the first issue of the Italian journey with issue 7 of the larger series.

## Scope and interpretation

The initial screen covered 548 [inventory records](../_data/index.yaml) and 788 [digital access records](../_data/digital.yaml). The review log covers all 83 entries that group more than one sale lot and 43 further entries selected from title, publication, extent, issue and scan information. The second group includes works bound together, single volumes selected from longer series and works known from the handover. The counts apply to these 126 records.

| Review status | Records | Meaning |
| --- | ---: | --- |
| `partial` | 55 | Some of the expected set can be identified. At least one additional part lacks clear coverage in the linked readers. |
| `different_part` | 7 | The identified scan opens on a different part or falls outside the recorded range. |
| `review` | 20 | Boundaries, numbering, supplements or ownership need further evidence. |
| `represented` | 22 | The expected divisions are represented, sometimes in one scan. |
| `other_edition` | 4 | All positions are represented using another edition or a mix of editions. |
| `selection` | 8 | The inventory concerns a selection from a larger work, sometimes an unidentified volume. |
| `no_link` | 6 | These multipart entries have no digital edition linked. |
| `copies` | 4 | The sale describes repeated copies of one work. |

The comparison used the 1801 wording, the handover where relevant, and the bibliographic descriptions in Michael Bollé and María Ocón Fernández, *Die Büchersammlung Friedrich Gillys (1772–1800)* (2019). The log notes conflicts with the surviving copies. On the digital side, evidence includes provider labels, [opening pages](edition-page-review.csv), cached manifest ranges, binding notes and selected internal pages or OCR. Multiple hosts for the same part count once. A general series homepage can lead to volumes that have no direct reader on the site.

This is a check of volume coverage. An opening page alone cannot rule out every additional text in a binding. Individual leaves, plates and OCR completeness have not been systematically checked. The screen may miss multipart works whose records lack any indication of division.

## Using the candidate list

Join the two CSV files on `pid`. The [candidate list](multivolume-candidates.csv) gives 66 distinct additional manifests for 38 records. Every endpoint returned JSON with at least one IIIF canvas. The provider date may refer to a series as a whole. Each candidate has a homepage, the tested manifest URL and a canvas count.

Start with `gap` (45) and `requested_part` (1). The latter is the second volume of *Ardinghello*. One candidate can supply several parts, as in [Octavo 197–198, parts 2 and 3](https://www.digitale-sammlungen.de/en/view/bsb10767594). Adding all candidates in these categories would still leave some sets incomplete.

The remaining rows distinguish `closer_edition` (2), `other_edition` (5), `alternative` copies of represented material (4), `context` for Folio 43 (6) and `compare` for Folio 59–62 (3). These categories keep the publication history separate from claims about Gilly’s holdings.
