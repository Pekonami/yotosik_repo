require "json"

module Steam
  class LibrarySyncService
    Result = Struct.new(:success, :message, :juegos, :importaciones, :job_id, keyword_init: true)

    def initialize(persona:, steam_account_id:, api_client: Steam::ApiClient.new)
      @persona = persona
      @steam_account_id = steam_account_id.to_s.strip
      @api_client = api_client
    end

    def call
      return failure("Debes registrar un Steam ID de 64 bits.") if @steam_account_id.blank?

      response = @api_client.owned_games(@steam_account_id)
      games = Array(response.dig("response", "games"))
      return failure("Steam no devolvió juegos para esa cuenta.") if games.empty?

      juegos = []
      importaciones = []

      ApplicationRecord.transaction do
        games.each do |game_data|
          app_id = game_data["appid"].to_i
          next if app_id <= 0

          juego = upsert_juego(game_data, app_id)
          importacion = upsert_importacion(juego, game_data)

          juegos << juego
          importaciones << importacion
        end
      end

      Steam::RequirementsSyncJob.perform_later(
        persona_id: @persona.id,
        importacion_ids: importaciones.map(&:id)
      ) if importaciones.any?

      success(
        "Biblioteca de Steam sincronizada: #{juegos.count} juegos actualizados. Los requisitos se procesarán en segundo plano.",
        juegos.uniq,
        importaciones,
        nil
      )
    rescue StandardError => e
      failure("No se pudo sincronizar Steam: #{e.message}")
    end

    private

    def upsert_juego(game_data, app_id)
      juego = Juego.find_or_initialize_by(steam_app_id: app_id)
      juego.nombre = game_data["name"].presence || juego.nombre.presence || "Steam App #{app_id}"
      juego.save!
      juego
    end

    def upsert_importacion(juego, game_data)
      importacion = ImportacionSteam.find_or_initialize_by(
        persona: @persona,
        juego: juego,
        url: "steam://owned/#{juego.steam_app_id}"
      )

      importacion.estado = "completado"
      importacion.raw_payload = {
        source: "steam_owned_games",
        steam_account_id: @steam_account_id,
        owned_game: game_data,
        requirements: {},
        requirements_status: "pendiente",
        synced_at: Time.current.iso8601
      }.to_json
      importacion.save!
      importacion
    end

    def success(message, juegos, importaciones, job_id)
      Result.new(success: true, message: message, juegos: juegos, importaciones: importaciones, job_id: job_id)
    end

    def failure(message)
      Result.new(success: false, message: message, juegos: [], importaciones: [], job_id: nil)
    end
  end
end