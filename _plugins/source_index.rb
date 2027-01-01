# frozen_string_literal: true

module GillysLibrary
  # Index citations without relying on the order in which Jekyll renders pages.
  class SourceIndex < Jekyll::Generator
    def generate(site)
      data = site.data
      sources = data.fetch("sources")
      mappings = sources.fetch("structured")
      records = {}
      formats = data.fetch("metadata").fetch("formats")
      collections = Hash.new { |hash, pid| hash[pid] = [] }
      data.fetch("collections").each do |collection|
        collection.fetch("pids").each { |pid| collections[pid] << collection["text"] }
      end

      data.fetch("index").sort_by { |item| item.fetch("index") }.each do |item|
        pid = item.fetch("pid")
        keys = citation_keys([item, collections[pid]])
        mappings.fetch("catalogues").each do |catalogue, key|
          keys << key if item.dig("catalogue_references", catalogue) || data["catalogue_targets"].dig(catalogue, pid)
        end
        mappings.fetch("prices").each do |price, key|
          keys << key if item.dig("price_references", price, "text")
        end
        keys.uniq.each do |key|
          next unless sources["literature"].key?(key) || sources["archives"].key?(key)

          (records[key] ||= []) << item
        end
      end
      data["source_records"] = records
      data["source_lots"] = records.transform_values do |items|
        next if items.size <= 5

        lots = items.sort_by do |item|
          location = item.fetch("catalogue_location")
          [%w[main appendix].index(location["section"]) || 2, formats.keys.index(location["format"]),
           location.dig("lots", 0) || item["index"]]
        end
        lots.group_by do |item|
          location = item.fetch("catalogue_location")
          next "Unnumbered works" unless location["lots"]

          format = formats.fetch(location["format"])
          location["section"] == "appendix" ? "Appendix · #{format}" : format
        end
      end

      # Only offer a viewer for the exact edition linked in the bibliography.
      copies = data.fetch("catalogues").values + data.fetch("price_sources").values
      data["source_viewers"] = copies.select { |copy| copy["manifest"] && copy["url"] }
                                     .to_h { |copy| [copy.fetch("url"), copy] }
    end

    private

    def citation_keys(value)
      case value
      when Hash then citation_keys(value.values)
      when Array then value.flat_map { |part| citation_keys(part) }
      when String then value.scan(%r{\]\(/sources/#([a-z0-9-]+)\)}).flatten
      else []
      end
    end
  end
end
