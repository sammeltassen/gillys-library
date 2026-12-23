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
labels = YAML.safe_load_file(File.join(root, "_data/metadata.yml"))
digital = YAML.safe_load_file(File.join(root, "_data/digital.yaml"))
editions = digital.group_by { |e| e["pid"] }
manifests = Hash.new { |hash, id| hash[id] = [] }

items.sort_by { |item| item.fetch("index") }.each do |item|
  pid = item.fetch("pid")
  directory = File.join(output, "items", pid)
  html = File.read(File.join(directory, "index.html"))
  record = JSON.parse(File.read(File.join(directory, "record.json")))
  embedded = html.scan(%r{<script type="application/ld\+json">(.*?)</script>}m).flatten
  abort "#{pid}: expected one matching JSON-LD block" unless embedded.one? && JSON.parse(embedded.first) == record
  abort "#{pid}: incorrect identifier" unless record["identifier"] == pid
  abort "#{pid}: incorrect title" unless record.dig("mainEntity", "name") == item.fetch("title").split.join(" ")
  url = record.fetch("url")
  abort "#{pid}: incorrect canonical URL" unless url.end_with?("/items/#{pid}/") && html.include?(%(<link rel="canonical" href="#{url}">))
  abort "#{pid}: missing JSON link" unless html.include?(%(href="#{url}record.json")) && html.include?(%(/items/#{pid}/record.json" type="application/json"))
  abort "#{pid}: incorrect thumbnail" unless record["thumbnailUrl"] == html[/<meta name="thumbnail" content="([^"]+)"/, 1]

  analysis = item.fetch("analysis")
  %w[languages subjects contributors].each do |field|
    values = analysis.fetch(field)
    abort "#{pid}: invalid #{field}" unless values.is_a?(Array) && values.uniq == values &&
                                            values.all? { |s| s.is_a?(String) && !s.strip.empty? }
    abort "#{pid}: missing #{field}" if field != "contributors" && values.empty?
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
  { "author" => "contributors", "subject" => "subjects" }.each do |param, field|
    analysis[field].each do |value|
      abort "#{pid}: missing #{param} link for #{value}" unless html.include?(%Q(?#{param}=#{CGI.escape(value)}"))
    end
  end
  abort "#{pid}: incorrect language codes" unless record["mainEntity"].fetch("inLanguage", []) == analysis["languages"] - %w[und zxx]
  abort "#{pid}: incorrect subjects" unless record.dig("mainEntity", "keywords") == analysis["subjects"]
  labels.fetch("copy_fields").each do |key, label|
    next unless item[key] && item[key] != "-"
    abort "#{pid}: missing #{key}" unless html.include?(%Q(<th scope="row">#{label}</th>))
  end
  item.fetch("price_references", {}).each do |source, price|
    next unless price
    label = labels.fetch("prices").fetch(source)
    abort "#{pid}: missing #{source}" unless html.include?(%Q(<th scope="row">#{label}))
  end
  abort "#{pid}: empty table heading" if html.match?(%r{<th scope="row">\s*</th>})
  JSON.generate(item).scan(/\[\^([^\]]+)\]:/).flatten.each do |note|
    abort "#{pid}: missing or repeated footnote #{note}" unless html.scan(%(id="fn:#{note}")).one?
  end

  copies = record.fetch("mentions", [])
  originals = editions.fetch(pid, [])
  ["Publication year", "Language", "Subjects"].each do |field|
    abort "#{pid}: missing AI label for #{field}" unless html.include?(%(<th scope="row">#{field} <a class="ai-tag"))
  end
  abort "#{pid}: incorrect edition label" unless html.include?('title="AI-assisted edition matching"') == !originals.empty?
  if originals.any? { |edition| edition["note"] || edition["match"] }
    abort "#{pid}: missing AI label for edition review" unless html.include?('title="AI-assisted edition review"')
  end
  abort "#{pid}: edition links differ" unless copies.map { |e| e["url"] } == originals.map { |e| e["url"] }
  copies.zip(originals).each do |copy, edition|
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
downloads = about.scan(/<a\b[^>]*\bdownload\b[^>]*>/).filter_map { |tag| tag[/href="([^"]+)"/, 1] }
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
