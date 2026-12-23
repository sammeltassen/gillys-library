# frozen_string_literal: true

module GillysLibrary
  class IIIFCollection < Jekyll::Generator
    # The collection and the individual JSON-LD records expose the same manifests.
    def self.manifest_links(edition)
      return [] unless edition["status"] == "verified"

      Array(edition["links"]).select do |link|
        link["type"] == "iiif" && link["status"] != "unconfirmed" && link["role"] != "alternate"
      end
    end

    def generate(site)
      editions = site.data.fetch("digital").group_by { |edition| edition.fetch("pid") }
      pages = site.data.fetch("edition_pages")
      providers = site.data.fetch("content_providers")
      manifests = {}

      site.data.fetch("index").sort_by { |item| item.fetch("index") }.each do |item|
        pid = item.fetch("pid")
        editions.fetch(pid, []).each do |edition|
          links = self.class.manifest_links(edition)
          links.each_with_index do |link, index|
            url = link.fetch("url")
            manifests[url] ||= {
              "url" => url,
              "label" => label(item, edition, link, links.size, index, providers),
              "thumbnail" => pages.dig(url, "plate", "thumbnail") || pages.dig(url, "start_page", "thumbnail"),
              "records" => {}
            }
            # One scan may be cited by several catalogue entries.
            manifests[url]["records"][pid] = item["catalogue_location"]["lots"] ? item["format"] : pid
          end
        end
      end
      # Some repositories hold multiple copies with identical catalogue metadata.
      manifests.values.group_by { |entry| entry["label"] }.each_value do |copies|
        next if copies.one?

        copies.each_with_index { |copy, i| copy["label"] += " · Scan #{i + 1}" }
      end
      site.data["iiif_manifests"] = manifests.values
    end

    private

    def label(item, edition, link, count, index, providers)
      provider = providers.fetch(edition.fetch("provider")).fetch("name")
      title = edition["title"] || CatalogueFilters.catalogue_plain_text(item.fetch("title"))
      volume = edition["volume"]
      detail = link["title"].to_s.sub(/\AIIIF manifest(?: \(Presentation \d+\))?(?: · )?/i, "")
      if detail.match?(/\A(?:volume|band)\b/i)
        volume = detail
      elsif !detail.empty?
        title = detail
      elsif count > 1
        volume ||= "Scan #{index + 1}"
      end
      [title.split.join(" "), volume, edition["date"], provider].compact.join(" · ")
    end
  end
end
