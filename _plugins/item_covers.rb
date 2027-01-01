# frozen_string_literal: true

require "set"
require "uri"

module GillysLibrary
  # Choose the opening scan and its viewer target without reordering the editions.
  class ItemCovers < Jekyll::Generator
    def generate(site)
      @pages = site.data.fetch("edition_pages")
      @providers = site.data.fetch("content_providers")
      @files = site.static_files.map(&:relative_path).to_set
      frame_thumbnails(site)
      choices = site.data.fetch("cover_choices")
      editions = site.data.fetch("digital").group_by { |edition| edition.fetch("pid") }
      site.data["item_covers"] = editions.to_h do |pid, copies|
        candidates = copies.flat_map { |copy| previews(copy) }
        choice = choices[pid]
        choice = { "start_page" => choice } unless choice.is_a?(Hash)
        preferred = choice.fetch("start_page")
        # Prefer reviewed colour scans. Otherwise favour IIIF, then other
        # readers, then PDFs. Retain the source order for equivalent copies.
        best = candidates.max_by do |preview|
          [preview["opening"] ? 1 : 0, preview["key"] == preferred ? 1 : 0,
           preview["format"], preview["plate"] ? 1 : 0, preview["related"] ? 0 : 1]
        end
        # A folded plate may be visible only in another verified copy of this work.
        if choice["plate"]
          source = candidates.find { |copy| copy["key"] == choice["plate"] }
          unless source && source["plate"] && best["key"] == preferred
            raise Jekyll::Errors::FatalException, "#{pid}: check the selected opening and plate"
          end
          best["plate"] = source["plate"].merge("credit" => source["credit"])
        end
        [pid, best]
      end
    end

    private

    def saved(page)
      page if page && @files.include?(page["thumbnail"])
    end

    # The libraries size the footer relative to the scan's width, including
    # landscape plates. Only the displayed thumbnail is cropped.
    def banner_fraction(manifest)
      case URI(manifest).host
      when "digital.ub.uni-paderborn.de"
        0.06
      when "iiif.slub-dresden.de", "opendata.uni-halle.de", "opendata2.uni-halle.de"
        0.05
      when "digi.ub.uni-heidelberg.de"
        # Three Heidelberg volumes carry a second row of logos.
        manifest.match?(%r{/(bibiena1753bd2|lairesse1727|montelatici1700)/}) ? 0.125 : 0.073
      end
    end

    def frame_thumbnails(site)
      @pages.each do |manifest, pages|
        fraction = banner_fraction(manifest)
        next unless fraction

        pages.values_at("start_page", "plate").compact.each do |page|
          next unless saved(page)

          # The thumbnail cache writes lossy WebP. Read only the VP8 frame
          # header so the browser can reserve the cropped space before loading.
          header = File.binread(site.in_source_dir(page.fetch("thumbnail")), 30)
          next unless header[8, 8] == "WEBPVP8 " && header.bytesize == 30

          width, height = header.unpack("@26v2")
          strip = (width * fraction).ceil
          next unless height > strip

          page["thumbnail_ratio"] = "#{width} / #{height - strip}"
        end
      end
    end

    def previews(edition)
      return [] unless edition["status"] == "verified"

      links = Array(edition["links"]).reject { |link| link["status"] == "unconfirmed" }
      sources = IIIFCollection.manifest_links(edition)
      sources.concat(links.select { |link| link["type"] == "digitized_volume" })
      sources << edition
      sources.filter_map do |source|
        key = source.fetch("url")
        pages = @pages[key]
        next unless pages

        opening = saved(pages["start_page"])
        plate = saved(pages["plate"])
        page = opening || plate
        next unless page

        manifest = key if source["type"] == "iiif"
        image = image_service(page, links) unless manifest
        portal = manifest ? edition.fetch("url") : key
        {
          "key" => key, "opening" => !opening.nil?, "page" => page,
          "plate" => (plate if plate && plate["thumbnail"] != page["thumbnail"]),
          "manifest" => manifest, "image" => image, "source" => portal,
          "credit" => @providers.fetch(edition.fetch("provider")).fetch("name"),
          "format" => source_rank(manifest || image, page["external_url"] || portal),
          "related" => edition["match"] == "related_edition"
        }
      end
    end

    def image_service(page, links)
      # A provider's first scanned page need not be the selected title page.
      external = page["external_url"]
      return external if external&.include?("/iiif/") && external.include?("/full/")

      links.find { |link| EditionGroups.image_for_page?(link, page) }&.fetch("url")
    end

    def source_rank(iiif, url)
      return 2 if iiif

      url.match?(/\.pdf(?:[?#]|\z)/i) ? 0 : 1
    end
  end
end
