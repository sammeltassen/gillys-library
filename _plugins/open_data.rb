# frozen_string_literal: true

require "csv"
require "json"
require "yaml"

module GillysLibrary
  class OpenData < Jekyll::Generator
    def generate(site)
      export(site, "catalogue", site.data.fetch("index"), %w[pid index author title original_title format publisher udk])
      export(site, "digital-editions", site.data.fetch("digital"), %w[pid provider title date volume url status match])
      english = site.data.fetch("english")
      write_page(site, "translations-en.json", JSON.pretty_generate(english) + "\n")
      write_page(site, "translations-en.yml", YAML.dump(english))
    end

    private

    def export(site, name, records, leading_columns)
      write_page(site, "#{name}.json", JSON.pretty_generate(records) + "\n")

      # Include optional fields even when they only occur in later records.
      columns = leading_columns | records.flat_map(&:keys)
      csv = CSV.generate(row_sep: "\r\n") do |table|
        table << columns
        records.each do |record|
          table << record.values_at(*columns).map do |value|
            value.is_a?(Hash) || value.is_a?(Array) ? JSON.generate(value) : value
          end
        end
      end
      write_page(site, "#{name}.csv", csv)
    end

    def write_page(site, filename, content)
      page = Jekyll::PageWithoutAFile.new(site, site.source, "data", filename)
      page.data["layout"] = nil
      page.data["render_with_liquid"] = false
      page.content = content
      site.pages << page
    end
  end
end
