# frozen_string_literal: true

# Run after bundle exec jekyll build. Accepts an optional build directory.
require "cgi"
require "csv"
require "json"
require "uri"
require "yaml"

root = File.expand_path("..", __dir__)
output = ARGV.fetch(0, File.join(root, "_site"))
items = YAML.safe_load_file(File.join(root, "_data/index.yaml"))
collections = YAML.safe_load_file(File.join(root, "_data/collections.yml"))
labels = YAML.safe_load_file(File.join(root, "_data/metadata.yml"))
digital = YAML.safe_load_file(File.join(root, "_data/digital.yaml"))
providers = YAML.safe_load_file(File.join(root, "_data/content_providers.yaml"))
editions = digital.group_by { |e| e["pid"] }
manifests = Hash.new { |hash, id| hash[id] = [] }
listing = File.read(File.join(output, "index.html"))
facets = listing.scan(/<details class="facet" data-name="([^"]+)"/).flatten
abort "Incorrect catalogue facet order" unless facets.first(7) == %w[format author year place language subject collection]
research = listing[%r{<details class="facet" data-name="research".*?</details>}m].to_s
abort "Missing Translator’s notes under Research" unless research.scan('name="research" value="translator-notes"').one?
abort "Unexpected public review priorities" if facets.include?("translation-reviews") || listing.include?('data-priority=')
tokens = listing.scan(/<li id="([^"]+)" data-facets="([^"]*)"/).to_h
provider_facet = listing[%r{<details class="facet" data-name="provider".*?</details>}m].to_s
provider_options = provider_facet.scan(%r{name="provider" value="provider-([^"]+)"><span>([^<]+)</span>})
provider_aliases = JSON.parse(CGI.unescapeHTML(provider_facet[/data-aliases="([^"]+)"/, 1]))
abort "Incorrect provider aliases" unless provider_aliases == labels.fetch("provider_aliases")
expected_options = providers.filter_map do |key, entry|
  [key, CGI.escapeHTML(entry.fetch("name"))] unless provider_aliases.key?("provider-#{key}")
end
abort "Missing searchable host and contributor options" unless provider_facet.include?('class="facet-search"') &&
  provider_options.sort == expected_options.sort
provider_variants = JSON.parse(CGI.unescapeHTML(provider_facet[/data-variants="([^"]+)"/, 1]))
option_values = provider_options.map { |key, _| "provider-#{key}" }
abort "Incorrect provider search variants or alias targets" unless provider_variants == labels.fetch("provider_variants") &&
  ((provider_variants.keys | provider_aliases.values) - option_values).empty?
headings = listing.scan(%r{<a class="listing-title" href="[^"]*/items/([^/]+)/">([^<]+)</a>}).to_h
lot_labels = listing.scan(%r{<li id="([^"]+)" data-facets=.*?<span class="lot">([^<]+)</span>}m).to_h
author_facet = listing[%r{<details class="facet" data-name="author".*?</details>}m].to_s
abort "Missing authorship filters" unless author_facet.include?('data-field="contributors"') &&
  JSON.parse(CGI.unescapeHTML(author_facet[/data-authorship="([^"]+)"/, 1])) == labels.fetch("authorship")
formats = listing.scan(/name="format" value="([^"]+)"/).flatten
abort "Incorrect format options" unless formats.sort == labels.fetch("formats").keys.sort
place_facet = listing[%r{<details class="facet" data-name="place".*?</details>}m]
abort "Missing place finder" unless place_facet.include?('class="facet-search"') &&
                                   place_facet.include?('data-field="publication_places"') && place_facet.include?('data-missing="No place recorded"')
variants = JSON.parse(CGI.unescapeHTML(place_facet[/data-variants="([^"]+)"/, 1]))
places = items.flat_map { |item| item.dig("analysis", "publication_places") }.uniq
abort "Invalid place variants" unless variants == labels.fetch("place_variants") && (variants.keys - places).empty?
listing_analysis = listing.scan(/<li id="([^"]+)"[^>]*data-analysis="([^"]+)"/).to_h
details = listing.scan(%r{<li id="([^"]+)" data-facets=.*?<details class="record-details">(.*?)</details>}m).to_h
shelfmarks = listing.scan(/<li id="([^"]+)" data-facets=[^>]*data-shelfmark="([^"]+)"/).to_h
copy_fields = labels.fetch("copy_fields")
sources = YAML.safe_load_file(File.join(root, "_data/sources.yml"))
english = JSON.parse(File.read(File.join(output, "data/translations-en.json")))
drafts = YAML.safe_load_file(File.join(root, "_data/translations/en/items.yml"))
draft_intros = YAML.safe_load_file(File.join(root, "_data/translations/en/collections.yml"))
abort "Translation downloads differ" unless english == YAML.safe_load_file(File.join(output, "data/translations-en.yml"))
abort "Display markup in translation exports" if english.to_json.match?(/\{==|\{>>|marked_text|source_blockquotes/)
abort "Incomplete English glossary" unless english.dig("glossary", "abbreviations").keys.sort == sources.fetch("abbreviations").keys.sort
catalogues = YAML.safe_load_file(File.join(root, "_data/catalogues.yml"))
bibliography = File.read(File.join(output, "sources/index.html"))
source_ids = %w[literature archives repositories abbreviations].flat_map { |group| sources.fetch(group).keys }
abort "Duplicate source keys" unless source_ids.uniq == source_ids
source_ids.each do |key|
  abort "Missing or duplicate bibliography anchor #{key}" unless bibliography.scan(%(id="#{key}")).one?
end
literature = sources.fetch("literature")
ordered_keys = literature.sort_by do |_, entry|
  entry.fetch("label").downcase(:fold).unicode_normalize(:nfd).gsub(/[^a-z0-9]/, "")
end.map(&:first)
rendered_keys = bibliography.scan(%r{<div id="([^"]+)">}).flatten.select { |key| literature.key?(key) }
abort "Literature must form one alphabetical list" unless rendered_keys == ordered_keys
literature.each do |key, entry|
  row = bibliography[%r{<div id="#{key}">(.*?)</div>}m, 1]
  added = entry["origin"] == "editorial"
  abort "#{key}: incorrect AI tag" unless row.include?('class="ai-tag"') == added
  if added
    evidence = entry.fetch("evidence")
    abort "#{key}: invalid evidence" unless URI(evidence).is_a?(URI::HTTPS) &&
                                           row.include?(%(href="#{CGI.escapeHTML(evidence)}")) && !entry.key?("pages")
  else
    abort "#{key}: missing printed page" unless row.include?(entry.fetch("pages").join("–"))
  end
end
sources.fetch("structured").each_value do |mapping|
  mapping.each_value { |key| sources.fetch("literature").fetch(key) }
end
abort "Source tooltips must not be indexed in the listing" if listing.include?('class="source-reference"')

def check_ai_tags(label, html)
  ids = html.scan(%r{<a class="ai-tag" href="[^"]*/about/#(?:translations|use-of-ai)" aria-label="AI[^"]+" aria-describedby="(ai-tip-\d+)">AI</a><span id="\1" role="tooltip">[^<]+</span>}).flatten
  abort "#{label}: missing AI tooltip or duplicate ID" unless ids.uniq == ids && ids.size == html.scan('<a class="ai-tag"').size
end

check_ai_tags("sources", bibliography)
check_ai_tags("listing", listing)

CATALOGUE_LINK = %r{\[((?:[^\[\]\n]|\[[^\[\]\n]*\])+)\]\(((?:/|https?://)[^)\n]+)\)}

# Check every item tooltip, then recover the simple links used in the listing.
def check_source_links(pid, html, base_path, sources)
  ids = []
  simple = html.gsub(%r{<span class="source-reference"><a href="([^"]+)" aria-describedby="([^"]+)">([^<]+)</a><span id="\2" role="tooltip" lang="de">([^<]+)</span></span>}) do
    href, id, label, tip = Regexp.last_match.captures
    key = href.delete_prefix("#{base_path}/sources/#")
    entry = sources.dig("archives", key)
    if entry
      expected = [entry["title"], sources.fetch("repositories").fetch(entry["repository"])["name"], entry["shelfmark"]]
    else
      expected = [sources.dig("literature", key, "citation") || sources.dig("abbreviations", key, "expansion") ||
                  sources.dig("repositories", key, "name")]
    end
    text = CGI.unescapeHTML(tip)
    added = sources.dig("literature", key, "origin") == "editorial"
    abort "#{pid}: incorrect attribution for #{key}" unless text.start_with?("Redaktionelle Ergänzung (KI)") == added
    abort "#{pid}: invalid source tooltip #{href}" unless expected.first && expected.compact.all? { |s| text.include?(s) }
    ids << id
    %(<a href="#{href}">#{label}</a>)
  end
  abort "#{pid}: duplicate tooltip ID" unless ids.uniq == ids
  abort "#{pid}: missing tooltip" unless ids.size == html.scan(%(href="#{base_path}/sources/#)).size
  simple
end

def catalogue_links(value)
  case value
  when Hash then catalogue_links(value.values)
  when Array then value.flat_map { |entry| catalogue_links(entry) }
  when String then value.scan(CATALOGUE_LINK)
  else []
  end
end

def check_links(label, expected, html, base_path)
  return if expected.empty?

  rendered = html.scan(%r{<a href="([^"]+)">([^<]+)</a>}).map do |href, text|
    [CGI.unescapeHTML(text), CGI.unescapeHTML(href)]
  end.tally
  expected.tally.each do |(text, path), count|
    href = path.start_with?("/") ? base_path + path : path
    abort "#{label}: missing cross-reference #{text} to #{href}" unless rendered.fetch([text, href], 0) >= count
  end
end

def check_emphasis(label, values, html)
  expected = values.flatten.compact.join("\n").scan(%r{\b_([^_\n]+)_\b|<u>([^<]+)</u>}).map do |italic, underline|
    italic ? ["em", italic] : ["u", underline]
  end
  rendered = html.scan(%r{<(em|u)>(.*?)</\1>}m).map { |tag, text| [tag, CGI.unescapeHTML(text)] }
  abort "#{label}: incorrect source emphasis" unless expected.tally == rendered.tally
end

def passages(value)
  case value
  when Hash then value.key?("source_hash") ? [value.fetch("text")] : passages(value.values)
  when Array then value.flat_map { |entry| passages(entry) }
  else []
  end
end

# Inline notes drive the filters. Shared introductions appear only on items.
def check_reviews(label, html, drafts, exported)
  raw = passages(drafts)
  pattern = /\{==(.+?)==\}\{>>(high|normal) \| (.+?) \| (.+?)<<\}/
  expected = raw.flat_map { |text| text.scan(pattern) }.map do |phrase, _priority, _category, body|
    [phrase, body]
  end
  clean = raw.map { |text| text.gsub(pattern, '\1') }
  abort "#{label}: review altered translation text" unless clean.tally == passages(exported).tally
  abort "#{label}: raw review markup in HTML" if html.match?(/\{==|==\}|\{&gt;&gt;/)
  marks = html.scan(%r{<span class="translation-review"><mark tabindex="0" aria-describedby="(review-\d+)">([^<]+)</mark><span id="\1" role="tooltip"><strong>Translator’s note <span class="ai-tag">AI</span></strong> ([^<]+)</span></span>})
  actual = marks.map { |_, phrase, body| [CGI.unescapeHTML(phrase), CGI.unescapeHTML(body)] }
  abort "#{label}: incorrect review tooltips" unless actual.tally == expected.tally && actual.size == html.scan('class="translation-review"').size
  expected.any?
end

review_ids = listing.scan(/id="(review-\d+)"/).flatten
abort "Duplicate review tooltip IDs in listing" unless review_ids.uniq == review_ids

def check_translations(label, html, texts, base_path, preview: false)
  count = texts.size + (preview ? 1 : 0)
  controls = html.scan(/class="translation-options"/).size
  abort "#{label}: unexpected language controls" unless controls == (count.zero? ? 0 : 1)
  abort "#{label}: missing translation or original" unless html.scan('class="translation" lang="en"').size == count &&
                                                         html.scan('class="original" lang="de"').size == count &&
                                                         html.scan('class="version-label">English <span class="ai-reference"').size == count &&
                                                         html.scan('class="version-label" lang="en">German · Original').size == count
  return if count.zero?

  # Each displayed excerpt has a matching block in the original, including
  # passages inside footnotes. Consecutive quoted lines form one block.
  quotes = texts.sum { |text| text.scan(/(?:\A|\n\n)(?:    )?> /).size }
  versions = html.split(/<div class="(?:translation|original)" lang="(?:en|de)"/).drop(1)
  totals = versions.each_slice(2).map { |pair| pair.map { |part| part.scan("<blockquote>").size } }
  unless totals.all? { |en, de| en == de } && totals.sum(&:first) == quotes
    abort "#{label}: missing or unpaired block quotation"
  end

  headings = html.scan('class="ai-reference translation-tag"').size
  abort "#{label}: missing heading tags" unless headings.positive? &&
    html.scan(%(href="#{base_path}/about/#translations")).size == count + headings
  abort "#{label}: glossary link in English text" if texts.any? { |text| text.include?("/sources/#abbr-") }
  abort "#{label}: misplaced English footnote definition" if texts.any? { |text| text.match?(/[^\n]\[\^[^\]]+\]:/) }
  check_links(label, catalogue_links(texts), html, base_path)
  texts.join("\n").scan(/\[\^([^\]]+)\]:/).flatten.each do |note|
    %w[fn fnref].each do |prefix|
      id = "#{prefix}:en-#{note}"
      abort "#{label}: broken footnote #{id}" unless html.scan(%(id="#{id}")).one? && html.include?(%(href="##{id}"))
    end
  end
end

def check_german_paragraphs(label, section)
  original = section.to_s.partition('<div class="original" lang="de">').last.partition('<div class="footnotes"').first
  # A soft line break would collapse to a space. Verse can have multiple
  # lines within a single paragraph, and notes may have continuation lines.
  prose = original.gsub(%r{<blockquote>.*?</blockquote>}m, "")
  unless original.include?("<p>") && prose.scan(%r{<p>(.*?)</p>}m).flatten.none? { |p| p.include?("\n") }
    abort "#{label}: missing paragraph break in German description"
  end
end

def check_description_preview(pid, section, cell, base_path)
  url = "#{base_path}/items/#{pid}/"
  versions = /<div class="(?:translation|original)" lang="(?:en|de)"/
  full = section.split(versions).drop(1)
  previews = cell.to_s.split(versions).drop(1)
  abort "#{pid}: missing bilingual preview" unless full.size == 2 && previews.size == 2
  full.zip(previews).each do |source, preview|
    first, _, tail = source.partition('<div class="version-text"><p>').last.partition("</p>")
    # Compare formatted text, including review tooltips and links to the item's notes.
    expected = first.gsub('href="#fn:', %(href="#{url}#fn:))
    if tail.lstrip.start_with?("<p>", "<blockquote>")
      expected << %( <a class="read-more" lang="en" href="#{url}#description">Read more</a>)
    end
    content = preview.partition('<div class="version-text">').last
    paragraph = content.match(%r{\A<p(?: data-search-rest="([^"]*)")?>(.*?)</p>(?:\s*</(?:div|td)>)*\s*\z}m)
    abort "#{pid}: incorrect catalogue preview" unless paragraph && paragraph[2] == expected

    plain = tail.gsub(%r{<span id="review-\d+" role="tooltip"><strong>.*?</strong> [^<]+</span>}m, "").gsub(/<[^>]+>/, "")
    unless CGI.unescapeHTML(paragraph[1].to_s).split == CGI.unescapeHTML(plain).split
      abort "#{pid}: incomplete search text for description"
    end
  end
end

def check_related_works(pid, groups, section, output)
  lists = section.scan(%r{<details class="related-works">(.*?)</details>}m).flatten
  expected = groups.map { |group| group.fetch("pids") - [pid] }.reject(&:empty?)
  abort "#{pid}: missing or expanded related works" unless lists.size == expected.size
  lists.zip(expected).each do |list, members|
    links = list.scan(%r{<a href="[^"]*/items/([^/]+)/">(.*?)</a>}m)
    abort "#{pid}: incorrect related works" unless links.map(&:first) == members
    links.each do |other, link|
      thumbnail = JSON.parse(File.read(File.join(output, "items", other, "record.json")))["thumbnailUrl"]
      if thumbnail
        abort "#{pid}: incorrect cover for #{other}" unless link.include?(%(src="#{URI(thumbnail).path}")) && link.include?('loading="lazy"')
      else
        abort "#{pid}: missing fallback cover for #{other}" unless link.include?('class="empty-cover"')
      end
    end
  end
end

items.sort_by { |item| item.fetch("index") }.each do |item|
  pid = item.fetch("pid")
  directory = File.join(output, "items", pid)
  html = File.read(File.join(directory, "index.html"))
  check_ai_tags(pid, html)
  record = JSON.parse(File.read(File.join(directory, "record.json")))
  embedded = html.scan(%r{<script type="application/ld\+json">(.*?)</script>}m).flatten
  abort "#{pid}: expected one matching JSON-LD block" unless embedded.one? && JSON.parse(embedded.first) == record
  base_path = URI(record.fetch("url")).path.delete_suffix("/items/#{pid}/")
  html = check_source_links(pid, html, base_path, sources)
  abort "#{pid}: source markup in JSON-LD" if embedded.first.include?("/sources/#")
  abort "#{pid}: incorrect identifier" unless record["identifier"] == pid
  title = item.fetch("title").gsub(/\b_([^_\n]+)_\b/, '\1').gsub(%r{</?u>}, "").split.join(" ")
  heading = html[%r{<header class="item-heading">.*?</header>}m]
  abort "#{pid}: incorrect bibliographic title" unless record.dig("mainEntity", "name") == title &&
    record["name"] == title && CGI.unescapeHTML(headings.fetch(pid)) == title &&
    CGI.unescapeHTML(heading[%r{<h1[^>]*>(.*?)</h1>}m, 1]) == title
  abort "#{pid}: linked author in heading" if heading.include?("?author=")
  groups = collections.select { |group| group.fetch("pids").include?(pid) }
  translated = english.fetch("items").fetch(pid, {})
  if translated["original_title"]
    # Only the notes attached to the 1801 transcription are translated.
    transcription = item.fetch("original_title").split(/^\[\^.+?\]:/, 2).first.rstrip
    english_title = translated.dig("original_title", "text").split(/^\[\^.+?\]:/, 2).first.rstrip
    abort "#{pid}: changed 1801 transcription" unless english_title == transcription
  end
  introductions = groups.map { |group| english.dig("collections", group.fetch("id")) }
  draft = drafts.fetch(pid, {})
  draft_groups = groups.map { |group| draft_intros[group.fetch("id")] }
  has_notes = check_reviews(pid, html, [draft, draft_groups], [translated, introductions])
  note_filters = tokens.fetch(pid).split.grep(/\A(high|normal|translator-notes)\z/)
  abort "#{pid}: incorrect translator’s notes filter" unless note_filters == (has_notes ? ["translator-notes"] : [])
  check_translations(pid, html, passages([translated, introductions]), base_path)
  unless translated.empty? && introductions.compact.empty?
    abort "#{pid}: missing toolbar switch" unless html.match?(%r{class="item-toolbar"[^>]*>[^<]*<a[^>]*>Catalogue entry</a>\s*<div class="translation-options"})
  end
  detail = details.fetch(pid)
  preview = detail[%r{<td class="description".*?</td>}m]
  other_fields = detail.sub(preview.to_s, "")
  listed_fields = ["original_title", "publisher", *copy_fields.keys]
  listed = translated.values_at(*listed_fields)
  check_reviews("#{pid} listing", other_fields, draft.values_at(*listed_fields), listed)
  check_translations("#{pid} listing", detail, passages(listed), base_path, preview: translated["description"])
  if translated["description"]
    description = html[%r{<section aria-labelledby="description">.*?</section>}m]
    check_german_paragraphs(pid, description)
    check_description_preview(pid, description, preview, base_path)
    versions = record.dig("mainEntity", "description")
    abort "#{pid}: missing language-tagged descriptions" unless versions.map { |v| v.fetch("@language") } == %w[de en] &&
      versions.all? { |v| !v.fetch("@value").empty? }
    abort "#{pid}: Markdown quote marker in JSON-LD" if versions.last.fetch("@value").match?(/(?:\A|\s)> /)
  end
  texts = groups.map { |group| group.fetch("text") }
  check_emphasis(pid, item.values_at("title", "description", "ownership", "annotations") + texts +
                      passages([translated, introductions]), html.partition("<aside").first)
  section = html[%r{<section class="item-collection".*?</section>}m]
  abort "#{pid}: incorrect collection section" unless groups.empty? == section.nil? && html.include?('href="#collection"') == !groups.empty?
  if section
    check_related_works(pid, groups, section, output)
    groups.each do |group|
      link = %(?collection=#{group.fetch("id")}">#{CGI.escapeHTML(group.fetch("title"))}</a>)
      abort "#{pid}: missing collection link" unless section.include?(link)
      text = group.fetch("text")
      abort "#{pid}: missing introduction" unless CGI.unescapeHTML(section).include?(text[0, 40])
      text.scan(/\[\^([^\]]+)\]:/).flatten.each do |note|
        abort "#{pid}: incorrect collection note #{note}" unless html.scan(%(id="fn:#{note}")).one? && section.include?(%(href="#fn:#{note}"))
      end
    end
  end
  url = record.fetch("url")
  check_links(pid, catalogue_links([item, texts]), html, base_path)
  abort "#{pid}: unrendered links in page metadata" if html.partition("</head>").first.match?(CATALOGUE_LINK)
  abort "#{pid}: incorrect canonical URL" unless url.end_with?("/items/#{pid}/") && html.include?(%(<link rel="canonical" href="#{url}">))
  abort "#{pid}: missing JSON link" unless html.include?(%(href="#{url}record.json")) && html.include?(%(/items/#{pid}/record.json" type="application/json"))
  abort "#{pid}: incorrect thumbnail" unless record["thumbnailUrl"] == html[/<meta name="thumbnail" content="([^"]+)"/, 1]

  analysis = item.fetch("analysis")
  abort "#{pid}: incorrect catalogue analysis" unless JSON.parse(CGI.unescapeHTML(listing_analysis.fetch(pid))) == analysis
  %w[languages subjects contributors publication_places].each do |field|
    values = analysis.fetch(field)
    abort "#{pid}: invalid #{field}" unless values.is_a?(Array) && values.uniq == values &&
                                            values.all? { |s| s.is_a?(String) && !s.strip.empty? }
    abort "#{pid}: missing #{field}" if %w[languages subjects].include?(field) && values.empty?
  end
  years = analysis.fetch("year_ranges")
  years.each do |pair|
    abort "#{pid}: invalid publication years" unless pair.size == 2 && pair.all?(Integer) && pair.first <= pair.last
    abort "#{pid}: missing year link" unless html.include?("?from=#{pair.first}&amp;to=#{pair.last}\"")
  end
  abort "#{pid}: overlapping or unsorted periods" unless years.each_cons(2).all? { |a, b| a.last < b.first }
  analysis["languages"].each do |code|
    label = labels.fetch("languages").fetch(code)
    abort "#{pid}: missing language" unless html.include?(%Q(?language=#{code}">#{label}</a>))
  end
  place_links = html.scan(%r{href="#{Regexp.escape(base_path)}/\?place=([^"]+)">([^<]+)</a>})
  expected_places = analysis["publication_places"].map { |place| [CGI.escape(place), CGI.escapeHTML(place)] }
  expected_places = [["unknown", "No place recorded"]] if expected_places.empty?
  abort "#{pid}: incorrect publication place links" unless place_links == expected_places
  analysis["subjects"].each do |value|
    abort "#{pid}: missing subject link for #{value}" unless html.include?(%Q(?subject=#{CGI.escape(value)}"))
  end
  status = analysis["authorship"]
  names = analysis.fetch("contributors")
  if names.empty?
    expected_status = item["author"].to_s.start_with?("Anonym") ? "anonymous" : "unknown"
    abort "#{pid}: incorrect authorship status" unless status == expected_status
  elsif status && status != "anonymous"
    abort "#{pid}: named contributors with unknown authorship"
  end
  expected_authors = names.map { |name| [CGI.escape(name), CGI.escapeHTML(name)] }
  expected_authors << [status, labels.fetch("authorship").fetch(status)] if status
  format = item.dig("catalogue_location", "format")
  english_lot = lot_labels.fetch(pid)
  abort "#{pid}: inconsistent lot headings" unless heading.include?(%(<p class="item-lot">#{english_lot}</p>))
  location = item.fetch("catalogue_location")
  abort "#{pid}: incorrect English format label" unless english_lot.include?(labels.fetch("formats").fetch(format)) &&
    english_lot.start_with?("Appendix · ") == (location["section"] == "appendix") &&
    !english_lot.match?(/\b(?:Anhang|Klein Format|und|u\.|beigebunden)/)
  if location["lots"]
    numbers = english_lot.delete_prefix("Appendix · ").split(" · ").first
    printed = numbers.scan(/(\d+)(?:[–-](\d+))?/).flat_map { |lo, hi| (lo.to_i..(hi || lo).to_i).to_a }
    abort "#{pid}: incorrect lot numbers" unless printed == location["lots"]
  end
  format_link = %(href="#{base_path}/?format=#{format}">#{labels.fetch("formats").fetch(format)}</a>)
  bibliography_section = html[%r{<section aria-labelledby="bibliography">.*?</section>}m].to_s
  [bibliography_section, detail].each do |section|
    credits = section[%r{<td class="author">(.*?)</td>}m, 1].to_s
    authors = credits.scan(%r{href="#{Regexp.escape(base_path)}/\?author=([^"]+)">([^<]+)</a>})
    abort "#{pid}: incorrect contributor links" unless authors == expected_authors
    abort "#{pid}: missing format link" unless section.include?(format_link)
    abort "#{pid}: missing bibliographic title" unless section.include?('<td class="title">')
  end
  abort "#{pid}: incorrect language codes" unless record["mainEntity"].fetch("inLanguage", []) == analysis["languages"] - %w[und zxx]
  abort "#{pid}: incorrect subjects" unless record.dig("mainEntity", "keywords") == analysis["subjects"]
  institution = labels.dig("udk", "institution")
  inventories = html[%r{<dl id="inventories">.*?</dl>}m].to_s
  original_lot = CGI.escapeHTML(item.fetch("format"))
  show_lot = (location["lots"] || original_lot.include?("beigebunden")) && original_lot.tr("-", "–") != english_lot
  [detail, inventories].each do |section|
    sale_lot = section[%r{<div class="sale-lot">(.*?)</div>}m, 1]
    if show_lot
      abort "#{pid}: missing bilingual sale catalogue label" unless
        sale_lot&.include?(%(<span class="lot-english translation" lang="en">#{english_lot})) &&
        sale_lot.include?(%(<span class="lot-original original" lang="de">#{original_lot}</span>))
    elsif sale_lot
      abort "#{pid}: redundant sale catalogue label"
    end
  end
  abort "#{pid}: misplaced sale catalogue entry" if bibliography_section.include?('class="transcription"') ||
    inventories.include?('class="transcription"') != !!item["original_title"]
  abort "#{pid}: missing title assessment" if item["inventory_title_missing"] && !inventories.include?("no separate title")
  sources.fetch("structured").fetch("catalogues").each do |catalogue, key|
    next unless item.dig("catalogue_references", catalogue)

    label = catalogues.fetch(catalogue).fetch("label")
    check_links("#{pid} catalogue", [[label, "/sources/##{key}"]], inventories, base_path)
  end
  holding = %r{<th scope="row">Holding</th><td>(.*?)</td>}m
  replacement = !!item["replacement_or_other_collection"]
  status = if replacement
             "Replacement acquired after 1802 or a copy from another collection"
           elsif item["udk"]
             "Recorded as surviving"
           else
             "Recorded as displaced or missing"
           end
  abort "#{pid}: incorrect copy status" unless html[%r{<th scope="row">Copy status</th><td>(.*?)</td>}m, 1]&.strip == status
  if item["udk"]
    base = CGI.escape(item["udk"].split("-").first).gsub("+", "%20")
    lookup = item["udk_url"] || "%22#{base}%22,AND"
    abort "#{pid}: missing holding" unless inventories.include?("<dt>#{institution}</dt>") &&
      inventories.include?(CGI.escapeHTML(lookup)) && inventories.include?(%(>#{item["udk"]}</a>))
    identifier = record.dig("mainEntity", "identifier").find { |id| id["propertyID"] == institution }
    abort "#{pid}: incorrect shelfmark in JSON-LD" unless identifier && identifier["value"] == item["udk"] &&
      identifier["url"] == item["udk_url"] && identifier["description"] == analysis["udk_note"]
    if item["udk_as_written"]
      abort "#{pid}: missing manuscript shelfmark" unless inventories.include?("Shelfmark in manuscript #{item['udk_as_written']}")
    end
    if analysis["udk_note"]
      abort "#{pid}: missing shelfmark review" unless inventories.include?('aria-label="AI-assisted shelfmark review"') &&
        CGI.unescapeHTML(inventories).include?(analysis["udk_note"])
    end
    forms = item.values_at("udk", "udk_as_written").compact.join(" ")
    abort "#{pid}: incorrect searchable shelfmarks" unless shelfmarks[pid] == forms
    [[html, ""], [detail, "#{base_path}/items/#{pid}/"]].each do |source, prefix|
      note = source[holding, 1].to_s
      abort "#{pid}: missing holding link" unless note.include?(%(href="#{prefix}#inventories">#{institution}</a>))
      abort "#{pid}: incorrect holding note" unless note.include?("surviving") == !replacement &&
        note.include?("replacement") == replacement
    end
  elsif html.match?(holding) || detail.match?(holding) || inventories.include?("<dt>#{institution}</dt>") || shelfmarks.key?(pid)
    abort "#{pid}: unexpected holding"
  end
  visible = item.values_at("title", *listed_fields)
  check_links("#{pid} listing", catalogue_links(visible), other_fields, base_path)
  check_emphasis("#{pid} listing", visible + passages(listed), other_fields)
  copy_fields.each do |key, label|
    row = %r{<th scope="row">#{Regexp.escape(label)}(?: <span class="ai-reference translation-tag".*?</span></span>\s*)?</th><td[^>]*>(.*?)</td>}m
    expected = item[key] ? 1 : 0
    values = html.scan(row).flatten
    abort "#{pid}: missing, duplicate or empty #{key}" unless values.size == expected && values.none? { |s| s.strip.empty? }
    # Tooltip IDs are unique to each page.
    abort "#{pid}: inconsistent #{key} in listing" unless detail.scan(row).flatten.map { |s| s.gsub(/ai-tip-\d+/, "") } ==
      values.map { |s| s.gsub(/ai-tip-\d+/, "") }
  end
  prices = item.fetch("price_references", {}).compact
  price_section = html[%r{<details class="inventory-records price-references">.*?</details>}m]
  abort "#{pid}: missing or unexpected price section" unless prices.empty? == price_section.nil? &&
                                                            html.include?('href="#prices"') == !prices.empty?
  prices.each_key do |source|
    label = labels.fetch("prices").fetch(source)
    key = sources.dig("structured", "prices", source)
    heading = key ? %(<a href="#{base_path}/sources/##{key}">#{label}</a>) : label
    abort "#{pid}: missing #{source}" unless price_section.include?("<dt>#{heading}") &&
                                             price_section.scan(%(data-citation="#{source}")).one?
  end
  abort "#{pid}: empty table heading" if html.match?(%r{<th scope="row">\s*</th>})
  JSON.generate(item).scan(/\[\^([^\]]+)\]:/).flatten.each do |note|
    abort "#{pid}: missing or repeated footnote #{note}" unless html.scan(%(id="fn:#{note}")).one?
  end

  copies = record.fetch("mentions", [])
  originals = editions.fetch(pid, [])
  # Count a provider once per work, including when a host also supplied a mirror.
  identified = originals.reject { |edition| edition["status"] == "unconfirmed" }
  expected_providers = identified.flat_map { |edition| edition.values_at("provider", "contributor") }.compact.uniq
  actual_providers = tokens.fetch(pid).split.grep(/\Aprovider-/).map { |token| token.delete_prefix("provider-") }
  abort "#{pid}: incorrect content provider facets" unless actual_providers.sort == expected_providers.sort
  ["Publication year", "Place of publication", "Language", "Subjects"].each do |field|
    abort "#{pid}: missing AI label for #{field}" unless html.include?(%(<th scope="row">#{field} <span class="ai-reference"))
  end
  abort "#{pid}: incorrect edition label" unless html.include?('aria-label="AI-assisted edition matching"') == !originals.empty?
  if originals.any? { |edition| edition["note"] || edition["match"] }
    abort "#{pid}: missing AI label for edition review" unless html.include?('aria-label="AI-assisted edition review"')
  end
  abort "#{pid}: edition links differ" unless copies.map { |e| e["url"] } == originals.map { |e| e["url"] }
  imprints = html.scan(%r{<p class="edition-imprint">(.*?)</p>}m).flatten.map { |text| CGI.unescapeHTML(text) }
  abort "#{pid}: incorrect digital edition imprints" unless imprints == originals.filter_map { |e| e["imprint"] }
  copies.zip(originals).each do |copy, edition|
    abort "#{pid}: invalid host" unless providers.fetch(edition["provider"]).fetch("roles").include?("host")
    if edition["contributor"]
      source = providers.fetch(edition["contributor"])
      abort "#{pid}: invalid contributing institution" unless source.fetch("roles").include?("contributor")
      library = source.fetch("name")
      abort "#{pid}: incorrect contributing library" unless copy.dig("contributor", "name") == library && html.include?(CGI.escapeHTML(library))
    elsif copy.key?("contributor")
      abort "#{pid}: unexpected contributing library"
    end
    if edition["also_at"]
      counterpart = originals.find { |entry| entry["url"] == edition["also_at"] }
      abort "#{pid}: missing corresponding scan" unless counterpart
      host = providers.fetch(counterpart["provider"]).fetch("name")
      abort "#{pid}: incorrect corresponding host" unless html.include?(%(<a href="#{CGI.escapeHTML(edition["also_at"])}">#{CGI.escapeHTML(host)}</a>))
    end
    if edition["thumb"] && !html.include?(%(href="#{CGI.escapeHTML(edition["thumb"])}"))
      abort "#{pid}: missing source thumbnail"
    end
    expected = Array(edition["links"]).filter_map do |link|
      next unless edition["status"] == "verified" && link["type"] == "iiif"
      link["url"] unless link["status"] == "unconfirmed" || link["role"] == "alternate"
    end
    actual = copy.fetch("subjectOf", []).map { |manifest| manifest.fetch("url") }
    abort "#{pid}: manifest links differ" unless actual == expected
    actual.each { |id| manifests[id] << url }
  end
end

collection = JSON.parse(File.read(File.join(output, "iiif/collection.json")))
abort "Incorrect IIIF collection type" unless collection["type"] == "Collection" &&
                                         collection["@context"] == "http://iiif.io/api/presentation/3/context.json"
id = URI(collection.fetch("id"))
abort "Incorrect collection URL" unless id.absolute? && id.path.end_with?("/iiif/collection.json")
about = File.read(File.join(output, "about/index.html"))
chart = about[%r{<figure class="edition-history">.*?</figure>}m].to_s
snapshots = YAML.safe_load_file(File.join(root, "_data/edition_history.yml"))
available = digital.select { |edition| edition["status"] == "verified" }
coverage = available.map { |edition| edition.fetch("pid") }.uniq.size
abort "Incorrect digital edition history in Credits" unless
  chart.scan(/<time datetime="([^"]+)"/).flatten == snapshots.map { |entry| entry.fetch("date") } &&
  chart.scan(%r{<span class="edition-count">(\d+)</span>}).flatten.map(&:to_i) == snapshots.map { |entry| entry.fetch("count") } + [available.size] &&
  chart.include?("#{coverage} of #{items.size} catalogue records")
abort "Missing collection link" unless about.include?(%(href="#{id.path}"))
entries = collection.fetch("items")
abort "Collection differs from record manifests" unless entries.map { |ref| ref["id"] } == manifests.keys
entries.each do |entry|
  url = entry.fetch("id")
  abort "#{url}: invalid manifest reference" unless entry["type"] == "Manifest" && !entry.key?("items")
  abort "#{url}: missing manifest label" if entry.fetch("label").values.flatten.all? { |text| text.strip.empty? }
  records = entry.fetch("homepage").map { |link| link.fetch("id") }
  abort "#{url}: incorrect record links" unless records == manifests.fetch(url).uniq
end

base_path = id.path.delete_suffix("/iiif/collection.json")
abort "Missing bibliography link" unless about.include?(%(href="#{base_path}/sources/"))
access = YAML.safe_load_file(File.join(root, "_data/source_access.yml"))
access.each do |group, entries|
  entries.each_key { |key| sources.fetch(group).fetch(key) }
end
literature.each do |key, entry|
  row = bibliography[%r{<div id="#{key}">(.*?)</div>}m, 1]
  links = access.fetch("literature").fetch(key, {})
  expected = []
  if (pid = links["pid"])
    item = items.find { |work| work["pid"] == pid }
    abort "#{key}: invalid Gilly record" unless item && row.include?(CGI.escapeHTML(item.fetch("format")))
    expected << "#{base_path}/items/#{pid}/"
  end
  links.fetch("editions", {}).each_value do |url|
    abort "#{key}: invalid edition URL" unless URI(url).is_a?(URI::HTTPS) && URI(url).host
    expected << url
  end
  links.fetch("dnb", {}).each_value do |idn|
    abort "#{key}: invalid DNB identifier" unless /\A\d{8,9}[\dX]\z/.match?(idn)
    expected << "https://d-nb.info/#{idn}"
  end
  expected << entry["evidence"] if entry["evidence"]
  rendered = row[%r{<dd class="source-links".*?</dd>}m].to_s.scan(/href="([^"]+)"/).flatten
  abort "#{key}: incorrect access links" unless rendered.map { |href| CGI.unescapeHTML(href) } == expected.uniq
end
access.fetch("archives").each do |key, url|
  row = bibliography[%r{<div id="#{key}">(.*?)</div>}m, 1]
  abort "#{key}: missing file link" unless URI(url).fragment && row.include?(%(href="#{CGI.escapeHTML(url)}"))
end
access.fetch("repositories").each do |key, inventory|
  section = bibliography[%r{<h3 [^>]*id="#{key}".*?<dl}m]
  abort "#{key}: missing inventory" unless section.include?(%(href="#{CGI.escapeHTML(inventory.fetch("url"))}"))
end
puts "Verified #{source_ids.size} bibliography anchors and item tooltips."
abort "Missing AI explanation" unless about.include?('id="use-of-ai"')
catalogue_links([items, collections]).each do |text, path|
  target = URI(path)
  next if target.is_a?(URI::HTTP) && target.host

  if target.path == "/"
    filters = CGI.parse(target.query)
    author = filters.fetch("author").first
    matches = items.select { |item| item.dig("analysis", "contributors").include?(author) }
    if filters.key?("to")
      last_year = Integer(filters["to"].first)
      matches.select! { |item| Array(item.dig("analysis", "year_ranges")).any? { |start, _| start <= last_year } }
    end
    abort "#{text}: empty catalogue filter" if matches.empty?
    if target.fragment && (!listing.include?(%(id="#{target.fragment}")) || matches.none? { |item| item["pid"] == target.fragment })
      abort "#{text}: missing catalogue entry #{target.fragment} in filtered results"
    end
  elsif target.path == "/sources/"
    abort "#{text}: missing bibliography destination" unless source_ids.include?(target.fragment)
  else
    page = File.join(output, target.path, "index.html")
    abort "#{text}: missing destination #{path}" unless File.file?(page) && (!target.fragment || File.read(page).include?(%(id="#{target.fragment}")))
  end
end
abort "Incorrect AI link" unless listing.include?(%(class="ai-tag" href="#{base_path}/about/#use-of-ai"))
price_sources = YAML.safe_load_file(File.join(root, "_data/price_sources.yaml"))
reviews = CSV.read(File.join(root, "_documentation/price-verification.csv"), headers: true)
by_citation = reviews.group_by { |row| [row["pid"], row["citation"]] }
%w[surviving replacement annotations illustrations].each do |key|
  abort "Missing Research option for #{key}" unless listing.scan(%(name="research" value="#{key}")).one?
  expected = items.select do |item|
    case key
    when "surviving" then item["udk"] && !item["replacement_or_other_collection"]
    when "replacement" then item["replacement_or_other_collection"]
    else Array(item[key]).any? { |value| !["", "-"].include?(value.strip) }
    end
  end
  actual = tokens.select { |_, values| values.split.include?(key) }.keys
  abort "Incorrect Research filter for #{key}" unless actual.sort == expected.map { |item| item["pid"] }.sort
  puts "Verified #{actual.size} records for research=#{key}."
end
collection_ids = collections.map { |group| group.fetch("id") }
abort "Duplicate collection identifiers" unless collection_ids.uniq == collection_ids
collections.each do |group|
  key = group.fetch("id")
  option = %(name="collection" value="#{key}"><span>#{CGI.escapeHTML(group.fetch("title"))}</span>)
  abort "Missing collection facet for #{key}" unless listing.scan(option).one?
  members = tokens.select { |_, values| values.split.include?(key) }.keys
  abort "Incorrect collection members for #{key}" unless members.any? && members.sort == group.fetch("pids").sort
end
puts "Verified #{collections.size} collections covering #{collections.flat_map { |group| group.fetch("pids") }.uniq.size} records."

price_keys = labels.fetch("prices").keys.grep(/\A(?:heinsius_|rostisch_)/)
price_groups = { "heinsius_1813" => "heinsius_1812", "heinsius_undated" => "heinsius_1793" }
price_keys.each do |key|
  visible = listing.include?(%(name="inventories" value="#{key}"))
  abort "Incorrect price filter for #{key}" unless visible == !price_groups.key?(key)
end

passages = Hash.new { |hash, key| hash[key] = [] }
price_sources.each do |key, source|
  manifest = source.fetch("manifest")
  abort "Missing catalogue link for #{key}" unless about.include?(%(href="#{source.fetch("url")}")) &&
                                                 about.include?("manifest=#{CGI.escape(manifest)}")
  path = File.join(root, "_data/catalogue_targets", "#{key}.json")
  next unless File.exist?(path)

  json_path = "/annotations/#{key}.json"
  page = JSON.parse(File.read(File.join(output, json_path)))
  abort "Missing AnnotationPage for #{key}" unless page["type"] == "AnnotationPage" &&
                                                 URI(page.fetch("id")).path == base_path + json_path &&
                                                 about.include?(%(href="#{base_path}#{json_path}"))
  annotations = page.fetch("items").to_h { |annotation| [annotation.fetch("id"), annotation] }
  abort "Duplicate annotations for #{key}" unless annotations.size == page["items"].size
  JSON.parse(File.read(path)).each do |pid, targets|
    html = File.read(File.join(output, "items", pid, "index.html"))
    targets.each_with_index do |target, i|
      citation = target.fetch("citation", key)
      passages[[pid, citation]] << "#{key} #{target.fetch("locator")}"
      row = by_citation.fetch([pid, citation]).first
      abort "#{pid}: inconsistent verification" unless target.fetch("status") == row["status"]
      image = target.fetch("image")
      region = target.fetch("viewer_xywh", target.fetch("xywh")).join(",")
      viewer = "manifest=#{CGI.escape(manifest)}&amp;cv=#{target.fetch("canvas_index")}&amp;xywh=#{region}"
      row_html = html[%r{<dd data-citation="#{citation}">.*?</dd>}m]
      abort "#{pid}: missing #{key} clipping" unless File.size?(File.join(output, image)) &&
                                                   row_html&.include?(%(src="#{base_path}#{image}")) && row_html.include?(viewer)
      if target["note"]
        abort "#{pid}: unmarked price assessment" unless row_html.include?('aria-label="AI-assisted price review"') &&
                                                        row_html.include?(CGI.escapeHTML(target["note"]))
      end
      annotation = annotations.delete("#{page["id"]}##{pid}-#{i + 1}")
      abort "#{pid}: incorrect #{key} annotation" unless annotation &&
        URI(annotation.dig("body", "id")).path == "#{base_path}/items/#{pid}/" &&
        annotation.dig("target", "source", "id") == target.fetch("canvas") &&
        annotation.dig("target", "source", "partOf", 0, "id") == manifest &&
        annotation.dig("target", "selector", "value") == "xywh=#{target["xywh"].join(",")}"
    end
  end
  abort "Unexpected annotations in #{key}" unless annotations.empty?
end

items.each do |item|
  pid = item.fetch("pid")
  item_prices = item.fetch("price_references", {}).compact.slice(*price_keys)
  expected = item_prices.keys.map { |key| price_groups.fetch(key, key) }.uniq
  abort "#{pid}: incorrect price facets" unless (tokens.fetch(pid).split & price_keys).sort == expected.sort
  next if item_prices.empty?

  html = File.read(File.join(output, "items", pid, "index.html"))
  item_prices.each do |key, value|
    review = by_citation.delete([pid, key])
    # The scan review records the transcription before editorial links were added.
    transcription = value["text"].gsub(CATALOGUE_LINK, '\1').strip
    abort "#{pid}: missing or stale #{key} review" unless review&.one? && review.first["cited_text"] == transcription
    locations = passages[[pid, key]]
    abort "#{pid}: incorrect #{key} locators" unless locations.sort == review.first["passages"].to_s.split(" | ").sort
    if locations.empty?
      note = price_sources.dig(key, "unlocated", pid)
      row_html = html[%r{<dd data-citation="#{key}">.*?</dd>}m]
      abort "#{pid}: missing review note" unless note && review.first["status"] == "unlocated" &&
                                               row_html.include?('aria-label="AI-assisted price review"') && row_html.include?(CGI.escapeHTML(note))
    end
  end
end
abort "Unexpected price reviews" unless by_citation.empty?
puts "Verified #{reviews.size} price references and #{passages.values.sum(&:size)} IIIF annotations."

downloads = about.scan(/<a\b[^>]*\bdownload\b[^>]*>/).filter_map { |tag| tag[/href="([^"]+)"/, 1] }
abort "Missing translation explanation" unless about.include?('id="translations"')
%w[json yml].each do |format|
  abort "Missing translation download" unless downloads.include?("#{base_path}/data/translations-en.#{format}")
end
puts "Verified English translations. Items: #{english.fetch('items').size}. Collections: #{english.fetch('collections').size}."
{ "catalogue" => items, "digital-editions" => digital }.each do |name, source|
  %w[json csv].each do |extension|
    path = "#{base_path}/data/#{name}.#{extension}"
    abort "Missing download link for #{path}" unless downloads.include?(path)
  end

  file = File.join(output, "data", name)
  abort "#{name}.json differs from YAML" unless JSON.parse(File.read("#{file}.json")) == source
  table = CSV.read("#{file}.csv", headers: true)
  abort "#{name}.csv: incorrect headers" unless table.headers.sort == source.flat_map(&:keys).uniq.sort
  abort "#{name}.csv: incorrect row count" unless table.size == source.size
  table.each_with_index do |row, i|
    row.each do |column, cell|
      value = source[i][column]
      if value.is_a?(Array) || value.is_a?(Hash)
        cell = JSON.parse(cell)
      else
        value = value&.to_s
      end
      abort "#{name}.csv: mismatch at record #{i + 1}, #{column}" unless cell == value
    end
  end
end

puts "Verified JSON and CSV for #{items.size} records and #{digital.size} digital editions."
puts "Verified #{items.size} JSON-LD records and a collection of #{entries.size} distinct IIIF manifests."
