# frozen_string_literal: true

require "cgi"
require "json"

module GillysLibrary
  module ItemJsonLd
    def item_json_ld(page, url, heading, source, thumbnail)
      item = page.fetch("item")
      providers = @context.registers[:site].data.fetch("content_providers")
      editions = page.fetch("editions").map { |edition| digital_copy(edition, providers) }
      data = {
        "@context" => "https://schema.org",
        "@type" => "WebPage",
        "@id" => url,
        "url" => url,
        "identifier" => item.fetch("pid"),
        "name" => CGI.unescapeHTML(heading),
        "citation" => source,
        "thumbnailUrl" => thumbnail,
        "mainEntity" => catalogue_work(item, url)
      }.compact
      translation = @context.registers[:site].data.dig("english", "items", item["pid"], "description", "text")
      if translation
        data["mainEntity"]["description"] = [
          { "@language" => "de", "@value" => data["mainEntity"].fetch("description") },
          { "@language" => "en", "@value" => plain_text(translation) }
        ]
      end
      data["mentions"] = editions unless editions.empty?

      # The same JSON is also embedded in HTML. A transcribed </script> must stay text.
      JSON.pretty_generate(data).gsub("<", '\u003c')
    end

    private

    def plain_text(value)
      text = catalogue_plain_text(value).split.join(" ")
      text unless text.empty? || text == "-"
    end

    def catalogue_work(item, url)
      analysis = item.fetch("analysis")
      languages = analysis.fetch("languages") - %w[und zxx]
      work = {
        "@type" => item["identification_status"] ? "CreativeWork" : "Book",
        "@id" => "#{url}#work",
        "name" => plain_text(item["title"]),
        "keywords" => analysis.fetch("subjects"),
        "description" => plain_text(item["description"]),
        "materialExtent" => plain_text(item["extent"])
      }.compact
      work["inLanguage"] = languages unless languages.empty?
      original = plain_text(item["original_title"])
      if original && original != work["name"] && !item["inventory_title_incorrect"] && !item["inventory_title_partial"] && !item["inventory_title_missing"]
        work["alternateName"] = original
      end

      # A credit can include editors, institutions or multiple people in different roles.
      credit = plain_text(item["author"])
      work["creditText"] = credit if credit
      if credit && !credit.match?(%r{/|\?|\A\[|\AAnonym|\(Hgg?\.\)})
        work["author"] = { "@type" => "Person", "name" => credit }
      end

      imprint = plain_text(item["publisher"])
      if imprint
        work["publication"] = { "@type" => "PublicationEvent", "name" => imprint }
        # Keep ranges, estimates and competing attributions in the imprint alone.
        year = imprint[/\s(\d{4})\z/, 1]
        work["datePublished"] = year if year && imprint.scan(/\d{4}/).one? && !imprint.match?(/\?|\b(?:oder|um|ca\.)\s/i)
      end

      identifiers = []
      if item.dig("catalogue_location", "lots")
        identifiers << { "@type" => "PropertyValue", "propertyID" => "Gilly sale catalogue (1801)", "value" => item["format"] }
      end
      if item["udk"]
        identifiers << {
          "@type" => "PropertyValue", "propertyID" => "Universität der Künste Berlin", "value" => item["udk"],
          "url" => item["udk_url"], "description" => item.dig("analysis", "udk_note")
        }.compact
      end
      work["identifier"] = identifiers unless identifiers.empty?
      work
    end

    # A linked copy can be a different edition. Never use its dates or identifiers for the inventory work.
    def digital_copy(edition, providers)
      provider = providers.fetch(edition.fetch("provider"))
      notes = []
      notes << "Related edition." if edition["match"] == "related_edition"
      notes << "Access could not be confirmed." unless edition["status"] == "verified"
      notes << edition["note"] if edition["note"]
      copy = {
        "@type" => "CreativeWork",
        "url" => edition.fetch("url"),
        "name" => plain_text(edition["title"]),
        "provider" => { "@type" => "Organization", "name" => provider["name"], "url" => provider["url"] }.compact
      }.compact
      if edition["contributor"]
        library = providers.fetch(edition["contributor"])
        copy["contributor"] = { "@type" => "Organization", "name" => library.fetch("name"), "url" => library["url"] }.compact
      end
      if edition["volume"]
        copy["identifier"] = {
          "@type" => "PropertyValue", "propertyID" => "Repository volume, part or copy", "value" => edition["volume"].to_s
        }
      end
      if edition["date"]
        date = edition["date"].to_s
        if date.match?(/\A\d{4}(-\d{2}-\d{2})?\z/)
          copy["datePublished"] = date
        else
          copy["publication"] = { "@type" => "PublicationEvent", "name" => date }
        end
      end
      copy["description"] = notes.join(" ") unless notes.empty?
      manifests = IIIFCollection.manifest_links(edition).map do |link|
        {
          "@type" => "DigitalDocument", "@id" => link["url"], "url" => link["url"],
          "name" => link["title"], "encodingFormat" => "application/ld+json"
        }
      end
      copy["subjectOf"] = manifests unless manifests.empty?
      copy
    end
  end
end

Liquid::Template.register_filter(GillysLibrary::ItemJsonLd)
