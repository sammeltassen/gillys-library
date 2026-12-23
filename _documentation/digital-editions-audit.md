# Digital editions audit

28 November 2026 · Original audit

**Update, 23 December 2026.** The [follow-up search](digital-editions-recheck.csv) added digital material for another 33 records. The [updated counts and notes](catalogue-index-update.md#digital-editions) include partial sets, individual museum prints and related editions.

**Update, 22 December 2026.** The figures below document the November audit. The [December review](catalogue-index-update.md#digital-editions) verified IIIF Presentation 3 manifests for all 46 Gallica editions across 37 inventory items and IIIF Presentation 2 manifests for all six Halle editions. Four unconfirmed HathiTrust readers were replaced with Getty scans on Internet Archive. Internet Archive now has 289 access records for 283 items. The catalogue maintainer confirmed access to the Royal Academy of Arts edition of folio 10, resolving the last of the five unconfirmed readers.

The catalogue now identifies digital material for **481 of 548 items**. Of the 471 items that previously had no link, **404** now have a match. The original file listed 123 access records for 77 items.

![Catalogue coverage and most-used repositories](digital-editions-overview.png)

| Coverage | Distinct catalogue items |
| --- | ---: |
| Verified IIIF manifest | 410 |
| Other verified digital access | 48 |
| Digitization attested by a catalogue only | 23 |
| Unresolved | 67 |

There are 790 access records and 687 distinct verified IIIF manifest URLs. A record can cover one volume, a set or another host for a corresponding scan. The 5 inherited records marked unconfirmed remain available as leads.

## Finding and checking editions

Every inventory item was searched in Internet Archive and K10plus. Follow-up searches used sale-catalogue wording, author variants, date limits, the BnF general catalogue, Google Books and title-specific web searches. Candidate titles were compared with the inventory’s work, author, date and volume where available. Search results sometimes included different works by the same author, another issue of a serial or a modern book quoting the title. The log records search terms and outcomes, source identifiers, changes to inherited URLs and the decision for every PID. [Item and URL log](digital-editions-log.csv)

Internet Archive records link to item metadata and a Presentation 3 manifest. A verified manifest returned IIIF JSON with canvases. Catalogue-attested records carry item-specific evidence that a digitization exists. That evidence remains available when the repository limits access to its reader. Verification applies to the date of this audit. A match identifies a work or comparable edition. Gilly’s own copy and the linked copy can differ. [Internet Archive IIIF service](https://github.com/internetarchive/iiif) · [K10plus SRU](https://sru.k10plus.de/opac-de-627) · [BnF SRU](https://api.bnf.fr/fr/api-sru-catalogue-general) · [Gallica OAI-NUM](https://api.bnf.fr/fr/entrepot-oai-pmh-de-gallica-et-des-expositions-virtuelles-oai-num)

The site’s viewer was also tested with Robert Adam’s *Ruins of the Palace of the Emperor Diocletian at Spalatro*. The viewer loaded the Internet Archive manifest and requested its page-image service successfully.

## Corrections to inherited records

- **Antoine Le Pautre, folio 58.** Four inherited records at Heidelberg and INHA describe Jean Le Pautre’s work. The catalogue links to Antoine’s work at Architectura. The log preserves each withdrawn URL.
- **Stuart and Revett, folios 1–3.** Four Getty scans now open individually. The inventory supplies 1762, 1788 and 1794 for the first three volumes. A separate note identifies the fourth volume as an extension of the set.
- **Repository migrations.** Göttingen, Weimar, Dresden and Tours have item-level replacement addresses. The two Polona records now link to the current reader, the digital object, its list of pages and an individual IIIF Image API service. The former Polona manifest addresses returned HTTP 404.
- **Manuscript coverage.** The ARCHITRAVE edition of Pitzler’s travel account provides the French section of the manuscript as a TEI transcription.

## Provider table and editions

Each access record joins to its host through `provider` and can credit a second institution through `contributor`. Both use stable keys in the provider table. A provider can have both roles. The host’s `iiif` field describes evidence in this inventory. `verified` indicates a working Presentation manifest, `image_only` indicates an observed page-image service, `unconfirmed` indicates an inherited endpoint that could not be opened, and `not_observed` indicates that this audit found no retained IIIF endpoint for that host. [Content providers](../_data/content_providers.yaml) · [Digital editions](../_data/digital.yaml)

The `url` identifies the reader or object. `links` carry typed endpoints, `match: related_edition` flags known edition differences, and `note` describes translations, partial coverage or volume distinctions. `also_at` connects a mirrored Internet Archive volume to a corresponding Bavarian State Library scan. The graph counts each inventory item once per host. The table includes hosts represented only by inherited leads.

| Host | Identified items | Items with verified manifests | Access records |
| --- | ---: | ---: | ---: |
| Internet Archive | 282 | 282 | 288 |
| Bayerische Staatsbibliothek · Münchener Digitalisierungszentrum | 162 | 162 | 191 |
| Universitätsbibliothek Heidelberg | 51 | 51 | 51 |
| Niedersächsische Staats- und Universitätsbibliothek Göttingen | 47 | 47 | 47 |
| Google Books | 46 | 0 | 46 |
| Bibliothèque nationale de France · Gallica | 37 | 0 | 46 |
| SLUB Dresden · Sachsen.digital | 33 | 31 | 33 |
| Herzogin Anna Amalia Bibliothek | 18 | 18 | 18 |
| Staatsbibliothek zu Berlin | 14 | 14 | 14 |
| e-rara | 14 | 14 | 14 |
| Universitäts- und Landesbibliothek Sachsen-Anhalt | 6 | 0 | 6 |
| iDAI.objects Arachne | 6 | 0 | 7 |
| Institut national d’histoire de l’art | 5 | 5 | 5 |
| Architectura · Université de Tours | 4 | 0 | 4 |
| Biblioteka Narodowa · Polona | 2 | 0 | 2 |
| Universitätsbibliothek der TU Berlin | 2 | 0 | 2 |
| ARCHITRAVE · TextGrid Repository | 1 | 0 | 1 |
| Bauhaus-Universität Weimar | 1 | 1 | 1 |
| Bibliothek der Franckeschen Stiftungen | 1 | 0 | 1 |
| Max Planck Digital Library · Digital Collections | 1 | 1 | 1 |
| Princeton University Library | 1 | 1 | 1 |
| Rijksmuseum | 1 | 0 | 1 |
| The Metropolitan Museum of Art | 1 | 0 | 1 |
| Thüringer Universitäts- und Landesbibliothek Jena | 1 | 1 | 1 |
| University of Wisconsin–Madison Libraries | 1 | 0 | 1 |
| Universitätsbibliothek Bielefeld | 1 | 1 | 1 |
| Universitätsbibliothek Paderborn | 1 | 1 | 1 |
| HathiTrust Digital Library | 0 | 0 | 4 |
| Royal Academy of Arts | 0 | 0 | 1 |

## Unresolved items in the original audit

**Folio 105 follow-up.** The [Kunstbibliothek search for OS 2130](https://search.smb.museum/?q=OS+2130) identifies four preparatory drawings by Gaetano Chiaveri, dated approximately 1735–1740. These are now linked under Digital editions with `match: preparatory_drawing`. The 1801 entry describes engravings, and the 2019 bibliography suggests that Gilly owned six prints by Lorenzo Zucchi. The museum’s plate numbers refer to OS 2130. The contents of Gilly’s bound set remain uncertain.

| Plate in OS 2130 | Kunstbibliothek record | Subject |
| --- | --- | --- |
| 3 | [Hdz08679](https://id.smb.museum/object/3971895) | Front façade |
| 4 | [Hdz08681](https://id.smb.museum/object/3971975) | Northwest elevation |
| 5 | [Hdz08682](https://id.smb.museum/object/3971991) | Longitudinal section |
| 7 | [Hdz08680](https://id.smb.museum/object/3971952) | Rear elevation |

The museum supplies direct JPEG links. No IIIF service was identified for these four records. The previews use photographs by Dietmar Katz, Staatliche Museen zu Berlin, Kunstbibliothek, marked [Public Domain Mark 1.0](https://creativecommons.org/publicdomain/mark/1.0/).

The log contains the searches for each of these items.

| Index | Inventory ID | Work |
| ---: | --- | --- |
| 14 | klein-format-anhang-34 | Almanac Historique & Généalogique pour l'année 1792 Avec l'approbation de L'Academie Royale des Sciences et belles lettres à Berlin |
| 15 | klein-format-anhang-35 | Almanac Historique & Généalogique pour l'année 1793 Avec l'approbation de L'Academie Royale des Sciences et belles lettres à Berlin |
| 16 | octavo-52 | An Act for Regulating of Buildings and Party-Walls, and Preventing Mischiefs by Fire, in London and Westminster, passed in the 14th Year of George III |
| 30 | octavo-91b | Sonderbare Erzählungen aus der Naturgeschichte nebst verschiedenen Regeln und Kunststücken für Gartenfreunde und Oekonomen |
| 71 | folio-115 | Prospectuum aedium, viarumque insigniorum urbis Venetiarum nautico certamine, ac nundinis adiectis. Tomus Primus. Tabulas XII complectens, quas Antoni |
| 78 | folio-100 | Beschreibung der Statüe zu Pferde, welche die Dänisch-Ostindische Handelsgeselschafft dem glorwürdigsten Andencken König Friederichs des Fünften gewei |
| 85 | octavo-229 | Catalogue des livres de la bibliothèque de feu le citoyen Blondel; dont la vente se fera en sa maison, rue des Martyrs - Montmartre, n°. 114, le premi |
| 94 | klein-format-anhang-11 | Le culte des Théophilantropes ou adorateurs de Dieu et amis des hommes, contenant leur manuel, leur catéchisme, et un recueil de discours, lecteurs, h |
| 97 | folio-105 | [Die katholische Kirche zu Dresden] |
| 104 | klein-format-anhang-18 | Cl. Claudianus ex optimorum codicum fide |
| 108 | octavo-51 | Architecture periodique, ou notice des travaux & approvisionnements que chacun peut faire, a peu de frais, chaque mois et chaque année, soit pour amél |
| 109 | quarto-49 | Collection de divers plans et façades |
| 125 | quarto-61 | Costume der ältesten Völker, von Herrn Dandre Bardon, nach den besten Denkmählern des Alterthums in getreuen Zeichnungen abgebildet und mit Erklärunge |
| 143 | octavo-anhang-140 | Meine Philosophie Aus dem Französischen des Herrn Dorat |
| 145 | folio-74 | Etudes d'architecture, de differents maitres italiens Mises au jour par le Sʳ Dumont |
| 147 | octavo-253 | Geographisch-statistische Reise durch Italien |
| 156 | octavo-anhang-129 | Histoires instructives de la Bible, ouvrage traduit de l'Allemand |
| 169 | folio-103 | Spectacles des vertus, des arts et des sciences historiques, poetiques, et allégoriques représentes dans les palais des dieux en cinqu parties infolio |
| 172 | quarto-10 | Dissertation sur les dégradations survenues aux piliers du dôme du panthéon français et sur les moyens d'y remédier |
| 194 | folio-80 | Recueil de différents projets d'architecture représentant plusieurs monumens publics et autres composé par Pierre Louis Philippes de la Guêpière |
| 196 | folio-117 | Mahlerische Skizzen von Deutschland |
| 199 | octavo-anhang-21-22 | Voyage historique d'Italie Contenant des recherches exactes sur le gouvernement, les moeurs, les fêtes, les spectacles, et les singularités des villes |
| 210 | octavo-anhang-74 | Litterarische Chronik |
| 211 | folio-75 | Les eglises des stations de Rome dediées par Israel Henriet A haulte et puissante Dame Marie Catherine de la Rochefoucauld. Marquise de Senicey, Comte |
| 222 | quarto-63 | Pisé, or, The art of building strong and durable walls, to the height of several stories, with nothing but earth or the most common materials, drawn u |
| 227 | octavo-27 | Briefe über die mahlerische Perspective |
| 234 | octavo-226-228 | Bibliothèque portative d'architecture élémentaire à l'usage des artistes divisée en six parties, Nouvelle Édition |
| 241 | klein-format-anhang-14 | Schlesiens Bardenopfer für das Jahr 1786 gesammelt und auf eigene Kosten herausgegeben von [...] |
| 242 | octavo-172 | Kearsleys' stranger's Guide, or Companion through London and Westminster, and the Country Round: Containing a Description of the Situation, Antiquity, |
| 275 | quarto-14 | Recueil de principes élémentaires de peinture, sur l'expression des paissons, suivi d'un abrégé sur la physionomie, et d'un exposé du systême nommé ph |
| 280 | klein-format-anhang-1 | Le migliori rime de migliori Poeti Italiani |
| 290 | klein-format-11-12 | Bd. 1: Annuaire du Lycee des arts, pour l'an 3e de la République française. 1794 et 1795. (vieux style.) [...] Bd. 2: Annuaire du Lycée des arts, pour |
| 300 | octavo-anhang-126 | Méthode nouvelle et très-facile pour apprendre l'Italien, ou grammaire françoise et italienne pratique [...] |
| 305 | octavo-anhang-95 | Leggiadrie dello stile Italiano, Ossia raccolta di pezzi scelti de' più eccellenti scrittori ed in prosa ed in poesia, per apprendere ad un tratto la  |
| 306 | octavo-anhang-30-33 | Géographie historique et littéraire de la France, contenant des détails sur l'origine, les révolutions, l'état actuel; les productions, l'industrie, l |
| 307 | klein-format-5-7 | Le voyageur a Paris, tableau pittoresque et moral de cette capitale |
| 316 | octavo-9-11 | Grundsätze der bürgerlichen Baukunst in drey Theilen: aus dem Italiänischen |
| 321 | octavo-anhang-137 | Œuvres dramatiques de M. de Moissy Nouvelle Édition |
| 334 | octavo-anhang-128 | Vom Unterschied des Accusativs und Dativs, oder des mich und mir, Sie und Ihnen u.s.w. Nebst einigen andern kleinen Schriften, die Deutsche Sprache be |
| 363 | quarto-anhang-10 | Onuphrii Panvinji. Veronensis. Fratris. Eremitae. Augustiniani Romanorvm Principivm Et Eorvm Quorvm Maxima In Italia Imperia Fvervnt Libri IIII: Eivsd |
| 364 | quarto-anhang-11 | Onuphrii Panvinii, Veronensis, Fratris Eremitae Augustiniani, Reipublicae Romanae. Comentariorum Libri Tres Et alia quedam, quorum seriem sequenspagin |
| 365 | quarto-93 | Description du théâtre de la ville de Vicence en Italie, chef-d'œuvre d'André Palladio, levé et dessiné par M. Patte |
| 366 | quarto-13 | Etudes d'Architecture, Contenant les Proportions générales, Entrecolonnemens, Portes, Niches, Croisées, Profils, Amortissements et détail, choisis des |
| 390 | octavo-anhang-15 | Vues générales sur l'Italie, Malte, etc. etc. Dans leurs rapports politiques avec la République française, et sur les limites de la France à la rive d |
| 403 | octavo-anhang-148-153 | Lettres sur Dresde à Madame *** Contenant une esquisse de ce que cette ville offre de plus remarquable aux etrangers |
| 411 | folio-101 | Larven nach den Modelen des berühmten Schlüters gezeichnet und in Kupfer geätzt von B. Rode |
| 419 | klein-format-13 | Saint-Cloud. Exposition des tapisseries des gobelins, porcelaines de Sèvres, et description des tableaux existants au château de Saint-Cloud |
| 424 | quarto-58 | [Sammlung landschaftlicher Darstellung der schönsten Landsitze und Parks in England] |
| 427 | quarto-57 | A Treatise on Theatres including some Experiments on sound |
| 429 | octavo-219 | Reise nach Griechenland. Aus dem Französischen des Herrn Savary übersetzt |
| 442 | klein-format-anhang-30 | Kalender der Musen und Grazien |
| 459 | klein-format-anhang-36 | Historisches Taschenbuch für das Jahr 1798 enthaltend des Grafen Macartney Gesandschaftsreise nach China in den Jahren 1792 bis 1794, Tagebüchern des  |
| 461 | folio-130 | [Unterricht der fünf Säulenordnungen] |
| 465 | octavo-200 | Versuch über den Geschmack in der Baukunst |
| 484 | octavo-91d | Catalogus von auserlesenen Garten Obst-Bäumen welche in der Baum-Schule zu Clasow bey Goldin in der Neumark zu haben bey dem Prediger B. F. Thiele |
| 488 | octavo-anhang-2 | Anfangsgründe der griechischen Sprache entworfen von Johann Georg Trendelenburg, Professor der griechischen und morgenländischen Literatur zu Danzig,  |
| 498 | quarto-73 | Projet d'un monument consacré à l'histoire naturelle, dédié à Monsieur le comte de Buffon, intendant du jardin du roi, de l'académie françoise, de cel |
| 500 | octavo-anhang-138 | Lecture amusante pour la jeunesse des deux sexes |
| 510 | folio-41 | Commentaires sur Vitruve éclaircis par les Figures et propres à être joints aux différentes Trauctions de cet Auteur, Avec Une Description des machine |
| 516 | octavo-210 | Neuste Reisen durch Schottland und Ireland, vorzüglich in Absicht auf die Naturgeschichte, Oekonomie, Manufakturen und Landsitze der Großen. Aus den b |
| 542 | quarto-42 | Zieglers Beantwortung der von dem k. pr. Generaldir. aufgegebenen Preisfrage, über die Ursachen der Festigkeit alter Römischer und Gothischer Gebäude, |
| 543 | folio-121 | Theoretisch-praktische Anweisung zu Schlosserarbeiten, nebst dazugehörigen Zeichnungen und Rissen |
| 544 | folio-71 | Collection (sans titre) de 198 planches, contenants les desseins de divers meubles, & ornements de portes, cheminés, & fenêtres. |
| 545 | folio-82 | Hotels & maisons de ville en France, blos Kupfer. |
| 546 | folio-83 | Sammlung italiänischer Ruinen und Prospekte, blos Kupfer. |
| 547 | folio-112 | Collection de châteaux & maisons de campagne en France, blos Kupf. |
| 548 | folio-126 | Collection de façades & plans de divers maisons, blos Kupfer. |
