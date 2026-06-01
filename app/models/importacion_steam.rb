require "json"

class ImportacionSteam < ApplicationRecord
  self.table_name = "importaciones_steam"

  belongs_to :juego
  belongs_to :persona, optional: true

  validates :url, :estado, presence: true

  def steam_payload
    JSON.parse(raw_payload.to_s)
  rescue JSON::ParserError
    {}
  end

  def steam_requirements
    steam_payload.fetch("requirements", {})
  end

  def steam_requirements_present?
    steam_requirements.values.any?(&:present?)
  end

  def steam_requirements_status
    steam_payload["requirements_status"].presence || "pendiente"
  end
end
