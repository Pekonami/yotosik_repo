require "test_helper"

class SteamLibrarySyncServiceTest < ActiveSupport::TestCase
  FakeSteamClient = Struct.new(:owned_response, :details_response) do
    def owned_games(_steam_account_id)
      owned_response
    end

    def app_details(app_id)
      { app_id.to_s => details_response[app_id.to_s] }
    end
  end

  test "sincroniza juegos y guarda requisitos de Steam" do
    persona = personas(:one)
    app_id = 999_001

    owned_response = {
      "response" => {
        "games" => [
          {
            "appid" => app_id,
            "name" => "Test Steam Game"
          }
        ]
      }
    }

    details_response = {
      app_id.to_s => {
        "success" => true,
        "data" => {
          "pc_requirements" => {
            "minimum" => "<strong>Minimum:</strong><br>8 GB RAM",
            "recommended" => "<strong>Recommended:</strong><br>16 GB RAM"
          }
        }
      }
    }

    service = Steam::LibrarySyncService.new(
      persona: persona,
      steam_account_id: "76561198000000000",
      api_client: FakeSteamClient.new(owned_response, details_response)
    )

    assert_difference("Juego.where(steam_app_id: #{app_id}).count", 1) do
      assert_difference("ImportacionSteam.count", 1) do
        assert_enqueued_jobs 1, only: Steam::RequirementsSyncJob do
          result = service.call

          assert result.success
          assert_match /sincronizada/i, result.message
          assert_equal "pendiente", result.importaciones.first.steam_requirements_status
        end
      end
    end

    importacion = ImportacionSteam.find_by(persona: persona, juego: Juego.find_by(steam_app_id: app_id))
    assert_equal "pendiente", importacion.steam_requirements_status
    assert_equal({}, importacion.steam_requirements)
  end
end