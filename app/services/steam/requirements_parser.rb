require "nokogiri"

module Steam
  class RequirementsParser
    def self.call(app_details)
      return {} if app_details.blank?

      data = if app_details.is_a?(Hash) && app_details["data"].is_a?(Hash)
               app_details["data"]
             else
               app_details.values.filter_map { |entry| entry["data"] if entry.is_a?(Hash) }.first
             end
      return {} unless data

      requirements = data["pc_requirements"] || {}

      {
        minimum: normalize_html(requirements["minimum"]),
        recommended: normalize_html(requirements["recommended"])
      }.compact_blank
    end

    def self.normalize_html(html)
      return if html.blank?

      fragment = Nokogiri::HTML.fragment(html)
      fragment.css("br").each { |node| node.replace(" ") }
      fragment.text.gsub(/(?<=:)(?=\S)/, " ").squish
    end
    private_class_method :normalize_html
  end
end