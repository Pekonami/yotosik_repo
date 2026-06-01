require "test_helper"

class SteamRequirementsSyncJobTest < ActiveSupport::TestCase
  FakeSteamClient = Struct.new(:details_response) do
    def app_details(app_id)
      { app_id.to_s => details_response[app_id.to_s] }
    end
  end

  test "actualiza requisitos de steam de una importacion" do
    persona = personas(:one)
    juego = juegos(:minecraft)
    importacion = ImportacionSteam.create!(
      persona: persona,
      juego: juego,
      url: "steam://owned/#{juego.steam_app_id}",
      estado: "completado",
      raw_payload: {
        source: "steam_owned_games",
        steam_account_id: persona.steam_account_id || "76561198000000000",
        owned_game: { "appid" => juego.steam_app_id, "name" => juego.nombre },
        requirements: {},
        requirements_status: "pendiente"
      }.to_json
    )

    details_response = {
      juego.steam_app_id.to_s => {
        "success" => true,
        "data" => {
          "pc_requirements" => {
            "minimum" => "<strong>Minimum:</strong><br>8 GB RAM",
            "recommended" => "<strong>Recommended:</strong><br>16 GB RAM"
          }
        }
      }
    }

    Steam::RequirementsSyncJob.perform_now(
      persona_id: persona.id,
      importacion_ids: [ importacion.id ],
      api_client: FakeSteamClient.new(details_response)
    )

    importacion.reload
    assert_equal "completado", importacion.steam_requirements_status
    assert_equal "Minimum: 8 GB RAM", importacion.steam_requirements["minimum"]
    assert_equal "Recommended: 16 GB RAM", importacion.steam_requirements["recommended"]
  end
end