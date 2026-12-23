# frozen_string_literal: true

require "digest"

module GillysLibrary
  # Only current translations are available to templates and data exports.
  # Keep the manuscript data intact, including the order of repeatable fields.
  class Translations < Jekyll::Generator
    priority :high

    def generate(site)
      data = site.data
      english = data.fetch("translations").fetch("en")
      @batches = english.fetch("provenance")
      items = data.fetch("index").to_h { |item| [item.fetch("pid"), item] }
      texts = data.fetch("collections").to_h { |entry| [entry.fetch("id"), entry.fetch("text")] }
      data["english"] = english.merge(
        "items" => current(english.fetch("items"), items, "items") || {},
        "collections" => current(english.fetch("collections"), texts, "collections") || {}
      )
    end

    private

    def current(entries, source, path)
      return if entries.nil?

      if entries.is_a?(Array)
        # Match by source text even if a remark or catalogue entry has moved.
        by_hash = entries.compact.to_h { |entry| [entry.fetch("source_hash"), entry] }
        values = Array(source).map { |original| by_hash[digest(original)] }
        (entries.compact - values).each { |entry| stale(path, entry) }
        checked = values.each_with_index.map { |entry, i| current(entry, source[i], "#{path}[#{i}]") }
        return checked if checked.any?

        return
      end

      if entries.key?("text")
        hash = digest(source)
        return stale(path, entries) unless hash && entries.fetch("source_hash") == hash

        validate(entries, original_text(source), path)
        return entries
      end

      fields = entries.to_h { |key, entry| [key, current(entry, source&.[](key), "#{path}.#{key}")] }.compact
      fields unless fields.empty?
    end

    def original_text(value)
      value.is_a?(Hash) ? value["text"] : value
    end

    def digest(value)
      text = original_text(value)
      Digest::SHA256.hexdigest(text) if text.is_a?(String)
    end

    def stale(path, entry)
      Jekyll.logger.warn "Translations:", "Omitting stale #{path} (#{entry['source_hash']})"
      nil
    end

    def validate(entry, original, path)
      text = entry.fetch("text")
      unless entry.fetch("origin") == "ai" && @batches.key?(entry.fetch("batch")) &&
             %w[unreviewed reviewed].include?(entry.fetch("review_status")) &&
             text.is_a?(String) && !text.strip.empty?
        raise Jekyll::Errors::FatalException, "Invalid English translation at #{path}"
      end

      # Glossary links may disappear when an abbreviation is written out.
      links = %r{\]\(((?!/sources/#abbr-)(?:/|https?://)[^)\n]+)\)}
      notes = /\[\^[^\]]+\]:?/
      unless original.scan(links).tally == text.scan(links).tally && original.scan(notes).tally == text.scan(notes).tally
        raise Jekyll::Errors::FatalException, "Changed links or footnotes in translation at #{path}"
      end
    end
  end
end
