# frozen_string_literal: true

require "cgi"

module GillysLibrary
  module SourceTooltips
    # Enrich the finished item once so IDs are unique across repeated includes,
    # footnotes and collection texts. Listing and search retain just the links.
    def source_tooltips(html)
      sources = @context.registers[:site].data.fetch("sources")
      prefix = Regexp.escape(relative_url("/sources/"))
      number = 0
      html.gsub(%r{<a href="(#{prefix}#([a-z0-9-]+))">([^<]+)</a>}) do
        href, key, label = Regexp.last_match.captures
        text = source_description(sources, key)
        id = "source-tip-#{number += 1}"
        %(<span class="source-reference"><a href="#{href}" aria-describedby="#{id}">#{label}</a>) \
          + %(<span id="#{id}" role="tooltip" lang="de">#{CGI.escapeHTML(text)}</span></span>)
      end
    end

    private

    def source_description(sources, key)
      if (entry = sources.dig("literature", key))
        citation = entry.fetch("citation")
        entry["origin"] == "editorial" ? "Redaktionelle Ergänzung (KI) — #{citation}" : citation
      elsif (entry = sources.dig("archives", key))
        repository = sources.fetch("repositories").fetch(entry.fetch("repository"))
        [entry.fetch("title"), repository.fetch("name"), entry["shelfmark"]].compact.join(" — ")
      elsif (entry = sources.dig("abbreviations", key))
        entry.fetch("expansion")
      elsif (entry = sources.dig("repositories", key))
        entry.fetch("name")
      else
        raise Jekyll::Errors::FatalException, "Unknown bibliography reference: #{key}"
      end
    end
  end
end

Liquid::Template.register_filter(GillysLibrary::SourceTooltips)
