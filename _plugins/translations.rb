# frozen_string_literal: true

require "digest"
require "cgi"

module GillysLibrary
  # Only current translations are available to templates and data exports.
  # Keep the manuscript data intact, including the order of repeatable fields.
  class Translations < Jekyll::Generator
    priority :high

    # CriticMarkup highlights with an adjacent review comment. Keep the comment
    # out of Markdown, especially when it quotes a footnote definition.
    REVIEW = /\{==([^{}\n]+)==\}\{>>(high|normal) \| ([^{}|\n]+) \| ([^{}\n]+)<<\}/
    DELIMITER = /\{==|==\}|\{>>|<<\}/

    def generate(site)
      data = site.data
      english = data.fetch("translations").fetch("en")
      @batches = english.fetch("provenance")
      items = data.fetch("index").to_h { |item| [item.fetch("pid"), item] }
      texts = data.fetch("collections").to_h { |entry| [entry.fetch("id"), entry.fetch("text")] }
      @notes = data["translation_notes"] = {}
      @priorities = data["review_priorities"] = {}
      @members = data.fetch("collections").to_h { |entry| [entry.fetch("id"), entry.fetch("pids")] }
      data["display_english"] = {
        "items" => current(english.fetch("items"), items, "items") || {},
        "collections" => current(english.fetch("collections"), texts, "collections") || {}
      }
      # Only the HTML templates need the marked passages. All exports and
      # JSON-LD continue to read the same clean, source-checked translation.
      data["english"] = english.merge(without_marks(data["display_english"]))
    end

    private

    def without_marks(value)
      case value
      when Array then value.map { |child| without_marks(child) }
      when Hash
        return value.except("marked_text", "source_blockquotes") if value.key?("text")

        value.transform_values { |child| without_marks(child) }
      end
    end

    def prepare_reviews(entry, path)
      text = entry.fetch("text")
      return entry unless text.is_a?(String) && text.match?(DELIMITER)

      type, key = path.split(".", 3)
      # A shared introduction is reviewed once but appears on every member page.
      pids = type == "collections" ? @members.fetch(key) : [key]
      marked = text.gsub(REVIEW) do
        phrase, priority, category, question = Regexp.last_match.captures
        if [phrase, category, question].any? { |part| part.strip.empty? || part.match?(DELIMITER) }
          raise Jekyll::Errors::FatalException, "Invalid translation review at #{path}"
        end
        pids.each { |pid| @priorities[pid] = Array(@priorities[pid]) | [priority] }
        id = "review-#{@notes.size + 1}"
        @notes[id] = { priority: priority, category: category, question: question.sub(/\A\[\^[^\]]+\]: /, "") }
        "{==#{id}:#{phrase}==}"
      end
      clean = text.gsub(REVIEW, '\1')
      if clean.match?(DELIMITER) || entry["review_status"] == "reviewed"
        raise Jekyll::Errors::FatalException, "Invalid or unresolved translation review at #{path}"
      end

      entry.merge("text" => clean, "marked_text" => marked)
    end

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

        translation = prepare_reviews(entries, path)
        validate(translation, original_text(source), path)
        return translation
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

  module TranslationReviews
    # Select only quotations identified by the editor. Long titles and catalogue
    # entries also use double quotes. The manuscript and its checksum stay intact.
    def source_blockquotes(text, openings)
      Array(openings).reduce(text) do |value, opening|
        start = %("#{opening})
        unless value.scan(start).one?
          raise Jekyll::Errors::FatalException, "Ambiguous or missing quotation: #{opening}"
        end

        # Keep the locator and footnote calls with the quotation. A locator
        # can itself contain a Markdown link. A clipped note may end mid-quote.
        match = value.match(/(\()?"(#{Regexp.escape(opening)}[^"]*)(?:"|\z)/)
        before = match.pre_match.rstrip
        body = match[1].to_s + match[2]
        after = match.post_match
        body << after.slice!(/\A\)?(?: \((?:[^()\n]|\([^()\n]*\))*\))?\.?(?:\[\^[^\]]+\])*/)
        # Subsequent blocks in a Markdown footnote need four spaces.
        indent = before.lines.last.to_s.match?(/\A\[\^[^\]]+\]:/) ? "    " : ""
        if !indent.empty? && after.start_with?(",")
          body << after.slice!(/\A[^\n]+/)
        end
        # Spaced dashes separate sections of the handwritten coinage note.
        block = body.split(/(?<=\.|\.\)) - /).map do |part|
          part.lines.map { |line| "#{indent}> #{line}" }.join
        end.join(" -\n#{indent}>\n")
        tail = after.start_with?("\n\n") ? after.lstrip : indent + after.lstrip
        [before, block, tail.rstrip].reject(&:empty?).join("\n\n")
      end
    end

    # Apply the wrapper after escaping and formatting the translated Markdown.
    def translation_reviews(html)
      notes = @context.registers[:site].data.fetch("translation_notes")
      result = html.gsub(/\{==(review-\d+):([^\n]+?)==\}/) do
        id, phrase = Regexp.last_match.captures
        note = notes.fetch(id)
        priority = note.fetch(:priority)
        category = CGI.escapeHTML(note.fetch(:category))
        question = CGI.escapeHTML(note.fetch(:question))
        %(<span class="translation-review" data-priority="#{priority}">) \
          + %(<mark tabindex="0" aria-describedby="#{id}">#{phrase}</mark>) \
          + %(<span id="#{id}" role="tooltip"><strong>#{priority.capitalize} priority · #{category}</strong>#{question}</span></span>)
      end
      if result.match?(Translations::DELIMITER)
        raise Jekyll::Errors::FatalException, "Unrendered translation review in #{html[0, 100]}"
      end
      result
    end
  end
end

Liquid::Template.register_filter(GillysLibrary::TranslationReviews)
