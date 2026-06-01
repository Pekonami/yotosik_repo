require "test_helper"

class ImportacionSteamTest < ActiveSupport::TestCase
  test "fixture minecraft_importacion es valido" do
    importacion = importaciones_steam(:minecraft_importacion)
    assert importacion.valid?
  end

  test "fixture elden_ring_importacion es valido" do
    importacion = importaciones_steam(:elden_ring_importacion)
    assert importacion.valid?
  end

  test "parsea requisitos guardados en raw_payload" do
    importacion = ImportacionSteam.new(
      juego: juegos(:minecraft),
      persona: personas(:one),
      url: "steam://owned/12345",
      estado: "completado",
      raw_payload: {
        requirements: {
          minimum: "8 GB RAM",
          recommended: "16 GB RAM"
        }
      }.to_json
    )

    assert_equal "8 GB RAM", importacion.steam_requirements["minimum"]
    assert importacion.steam_requirements_present?
  end

end
