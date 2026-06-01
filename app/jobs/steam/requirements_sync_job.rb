require "json"

module Steam
  class RequirementsSyncJob < ApplicationJob
    queue_as :default

    RATE_LIMIT_DELAY = 1.5

    def perform(persona_id:, importacion_ids:, api_client: nil)
      persona = Persona.find_by(id: persona_id)
      return unless persona

      api_client ||= Steam::ApiClient.new

      Array(importacion_ids).each_with_index do |importacion_id, index|
        sleep RATE_LIMIT_DELAY if index.positive?

        importacion = ImportacionSteam.includes(:juego).find_by(id: importacion_id, persona_id: persona.id)
        next unless importacion&.juego&.steam_app_id.present?

        details = api_client.app_details(importacion.juego.steam_app_id)
        payload = details[importacion.juego.steam_app_id.to_s]
        next unless payload.is_a?(Hash) && payload["success"]

        requirements = Steam::RequirementsParser.call(payload)
        update_importacion(importacion, payload, requirements)
      end
    end

    private

    def update_importacion(importacion, app_details_payload, requirements)
      current_payload = importacion.steam_payload
      current_payload["app_details"] = app_details_payload
      current_payload["requirements"] = requirements
      current_payload["requirements_status"] = requirements.present? ? "completado" : "sin_datos"

      importacion.update!(raw_payload: current_payload.to_json)
    end
  end
end