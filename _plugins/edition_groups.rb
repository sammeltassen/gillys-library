# frozen_string_literal: true

module GillysLibrary
  # Only the display groups copies. The record and collection exports retain
  # the original bibliography order and all machine-readable source links.
  module EditionGroups
    def edition_groups(editions)
      pages = @context.registers[:site].data.fetch("edition_pages")
      editions.group_by { |edition| edition.fetch("provider") }.map do |host, copies|
        contributors = copies.map { |copy| copy["contributor"] }.uniq
        # A portal may list an extra volume which also has its own record.
        primary = copies.filter_map { |copy| IIIFCollection.manifest_links(copy).first&.fetch("url") }
        {
          "host" => host,
          "contributor" => contributors.size == 1 ? contributors.first : nil,
          "copies" => copies.each_with_index.map do |edition, index|
            edition_display(edition, pages, primary, copies.size > 1 ? index + 1 : nil)
          end
        }
      end
    end

    def self.image_for_page?(link, page)
      return false unless link["type"] == "iiif_image" && page.is_a?(Hash)

      service = link.fetch("url").sub(%r{/(?:info\.json|full/.*)\z}, "")
      page["image"]&.start_with?(service + "/")
    end

    private

    def edition_display(edition, pages, primary, number)
      links = Array(edition["links"])
      volumes = IIIFCollection.manifest_links(edition).reject.with_index do |link, index|
        index.positive? && primary.include?(link["url"])
      end
      volumes.concat(links.select { |link| link["type"] == "digitized_volume" })
      native = pages.fetch(edition["url"], {})
      readings = volumes.each_with_index.map do |volume, i|
        {
          "page" => pages.dig(volume["url"], "start_page"),
          "manifest" => volume["type"] == "iiif" ? volume["url"] : nil,
          "portal" => volume["type"] == "digitized_volume" ? volume["url"] : nil,
          "label" => volumes.size > 1 ? volume_label(volume["title"], i + 1) : nil
        }
      end
      readings = image_previews(links, native) if readings.empty?

      {
        "edition" => edition,
        "label" => copy_label(edition, number, readings.size),
        "readings" => readings,
        "collection" => links.find { |link| link["type"] == "iiif_collection" }
      }
    end

    # A cached title page may be the only preview. Associate it with an
    # Image API link only if the two refer to the same scanned page.
    def image_previews(links, native)
      scans = links.select { |link| link["type"] == "iiif_image" }.map do |image|
        page = native.values.find { |entry| EditionGroups.image_for_page?(image, entry) }
        label = image["title"].sub(/ · IIIF Image API\z/, "").sub(/\AIIIF image \((.+)\)\z/, '\1').capitalize
        { "page" => page, "image" => image["url"], "label" => label }
      end
      start = native["start_page"]
      if start && start["thumbnail"] && (scans.empty? || start["external_url"]&.include?("/iiif/")) && scans.none? { |scan| scan["page"] == start }
        preview = { "page" => start }
        if start["external_url"]&.include?("/iiif/")
          preview.merge!("image" => start["external_url"], "label" => start["label"])
        end
        scans.unshift(preview)
      end
      scans
    end

    def copy_label(edition, number, count)
      volume = edition["volume"].to_s
      volume = "Volume #{volume}" if volume.match?(/\A\d+\z/)
      volume = volume.sub(/\Ac\.\s*(\d+)\z/, 'Copy \1')
      title = edition["title"].to_s
      if volume.empty? && number && count <= 1
        # The identifier distinguishes individual prints without repeating the work title.
        volume = title[/\((RP-P-[^)]+)\)\z/, 1] || title[/\b(?:Erster|Zweyter|Erstes|Zweytes) (?:Band|Theil|Heft)\b/i] || "Scan #{number}"
      end
      year = edition["date"].to_s
      year = nil if year.empty? || volume.include?(year) || edition["imprint"].to_s.include?(year)
      [volume.empty? ? nil : volume, year].compact.join(" · ")
    end

    # Some repositories supply the entire title in each volume designation.
    def volume_label(title, number)
      case title
      when /\b(?:Band|volume) ([0-9.]+)(?:\s+\((\d{4})\))?/i
        ["Volume #{Regexp.last_match(1)}", Regexp.last_match(2)].compact.join(" · ")
      when /; (\d+)\. ([\d\/]+)\z/
        "Volume #{Regexp.last_match(1)} · #{Regexp.last_match(2)}"
      when /\b(\w+ Heft)\b/
        Regexp.last_match(1)
      else
        "Scan #{number}"
      end
    end
  end
end

Liquid::Template.register_filter(GillysLibrary::EditionGroups)
