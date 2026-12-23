# frozen_string_literal: true

require "cgi"
require "set"

module GillysLibrary
  class ItemPages < Jekyll::Generator
    def generate(site)
      records = site.data.fetch("index").sort_by { |item| item.fetch("index") }
      editions = site.data.fetch("digital").group_by { |edition| edition["pid"] }
      identifiers = Set.new

      records.each_with_index do |item, index|
        pid = item["pid"]
        unless pid.is_a?(String) && pid.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/)
          raise Jekyll::Errors::FatalException, "Invalid inventory identifier: #{pid.inspect}"
        end
        unless identifiers.add?(pid)
          raise Jekyll::Errors::FatalException, "Duplicate inventory identifier: #{pid}"
        end

        directory = "items/#{pid}"
        page = Jekyll::PageWithoutAFile.new(site, site.source, directory, "index.html")
        json = Jekyll::PageWithoutAFile.new(site, site.source, directory, "record.json")
        record = {
          "item" => item,
          "editions" => editions.fetch(pid, []),
          "record_path" => page.url,
          "json_path" => json.url
        }
        page.data.merge!(record)
        page.data["layout"] = "item"
        page.data["position"] = index + 1
        page.data["previous_item"] = records[index - 1] if index.positive?
        page.data["next_item"] = records[index + 1]
        site.pages << page

        json.data.merge!(record)
        json.data["layout"] = nil
        json.content = "{% include item-data.html %}{{ json_ld }}\n"
        site.pages << json
      end
    end
  end

  module CatalogueFilters
    extend self

    # A shelfmark can contain an editorial insertion such as [ab 1804].
    LINK = %r{\[((?:[^\[\]\n]|\[[^\[\]\n]*\])+)\]\(((?:/|https?://)[^)\n]+)\)}

    # Keep cross-reference labels, omitting links, footnotes and emphasis in plain text.
    # Match Markdown underscores at word boundaries, leaving URL components intact.
    def catalogue_plain_text(value)
      value.to_s.sub(/^\[\^[^\]]+\]:.*\z/m, "").gsub(/\[\^[^\]]+\]/, "")
           .gsub(/^> ?/, "")
           .gsub(LINK, '\1')
           .gsub(%r{</?u>}, "").gsub(/\b_([^_\n]+)_\b/, '\1')
    end

    def catalogue_markdown(value, paragraphs = false)
      # Restore only Markdown quote markers after HTML escaping, including
      # indented quotes in footnotes. Keep HTML in the quotation escaped.
      value = value.gsub(/^( {4})?&gt;(?= |$)/, '\1>')
      # Each prose paragraph occupies one line in the original descriptions.
      # Leave quoted verse, indented footnote continuations and blank lines alone.
      value = value.gsub(/(?<=\S)\n(?=[^>\s])/, "\n\n") if paragraphs
      # Preserve ellipses and keep leading edition numbers out of Markdown lists.
      value.gsub("...", "&#46;&#46;&#46;").sub(/\A(\d+)\.(?=\s)/, '\1&#46;')
    end

    # Work on the rendered paragraph so that both languages keep inline links,
    # emphasis and footnote numbers, even when their paragraph breaks differ.
    def description_preview(html, item_url)
      first, closing, rest = html.partition("</p>")
      return html if closing.empty?

      url = CGI.escapeHTML(item_url)
      first = first.gsub('href="#fn:', %(href="#{url}#fn:))
      rest = rest.strip
      return first + closing if rest.empty?

      # Retain just the missing text for full-text search, including notes.
      # Review comments have already been separated from the highlighted words.
      plain = rest.gsub(/\{==review-\d+:([^\n]+?)==\}/, '\1').gsub(/<[^>]+>/, "").split.join(" ")
      first = first.sub("<p>") { %(<p data-search-rest="#{CGI.escapeHTML(CGI.unescapeHTML(plain))}">) }
      unless rest.start_with?('<div class="footnotes"')
        first << %( <a class="read-more" lang="en" href="#{url}#description">Read more</a>)
      end
      first + closing
    end

    def catalogue_excerpt(text, limit)
      words = text.split
      excerpt = words.first(limit).join(" ")
      return excerpt if words.size <= limit || excerpt.end_with?(".", "!", "?")

      excerpt.sub(/[,:]\z/, "") + "…"
    end
  end
end

Liquid::Template.register_filter(GillysLibrary::CatalogueFilters)
