---
layout: list
title: Catalogue
facets:
  format:
    label: Format
    open: true
    options:
      folio: Folios
      quarto: Quartos
      octavo: Octavos
      kleinformat: Small format
  author:
    label: Authors and contributors
    field: contributors
    search: Find a name
  year:
    label: Publication year
    open: true
    undated: No publication date
  place:
    label: Place of publication
    field: publication_places
    search: Find a place
    missing: No place recorded
  language:
    label: Language
    field: languages
  subject:
    label: Subject
    field: subjects
    search: Find a subject
  collection:
    label: Collections
  digital-editions:
    label: Digital editions
    open: true
    options:
      digital: With digital editions
      no-digital: Without digital editions
      iiif: With IIIF
      no-iiif: Without IIIF
  provider:
    label: Content provider
  inventories:
    label: Catalogues and holdings
    options:
      gilly_1801: 1801 sale catalogue
      obd_1825: Königliche Oberbaudeputation (1825)
      obd_1848: Königliche Oberbaudeputation (1848)
      akademie_1854: Königliche Akademie der Künste zu Berlin (1854)
      akademie_1893: Königliche Akademie der Künste zu Berlin (1893)
      udk: Universität der Künste Berlin holdings
    prices:
      heinsius_1793: [heinsius_1793, heinsius_undated]
      heinsius_1812: [heinsius_1812, heinsius_1813]
      rostisch_1786: [rostisch_1786]
  research:
    label: Research
    options:
      surviving: Surviving copies
      replacement: Replacements or copies from other collections
      annotations: With inscriptions or annotations
      illustrations: With illustration details
      unverified: Unverified work
      missing: Missing 1801 title
      partial: Partial 1801 title
      incorrect: Erroneous 1801 title
      source-error: Documented error in the 1801 description
      source-doubt: 1801 description questioned in the research
  # Temporary filter for the English translation review.
  translation-reviews:
    label: Translation reviews
    options:
      high: High priority
      normal: Normal priority
---
