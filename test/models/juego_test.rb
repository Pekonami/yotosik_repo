require "test_helper"

class JuegoTest < ActiveSupport::TestCase
  test "juego válido con nombre" do
    juego = Juego.new(nombre: "Minecraft")

    assert juego.valid?
  end

  test "juego inválido sin nombre" do
    juego = Juego.new

    assert_not juego.valid?
  end

  test "crear asociaciones" do
    juego = juegos(:minecraft)

    requisito = RequisitoJuego.create!(
      juego: juego,
      preset: "Ultra",
      resolucion: "2560x1440",
      fps_objetivo: 144
    )

    importacion = ImportacionSteam.create!(
      juego: juego,
      url: "https://store.steampowered.com/app/999999",
      estado: "completado"
    )

    assert_includes juego.requisitos_juegos, requisito
    assert_includes juego.importaciones_steam, importacion

    assert_equal "Ultra", requisito.preset
    assert_equal "completado", importacion.estado
  end

  test "eliminar juego elimina asociaciones" do
    juego = juegos(:minecraft)

    assert_difference("RequisitoJuego.count", -juego.requisitos_juegos.count) do
      assert_difference("ImportacionSteam.count", -juego.importaciones_steam.count) do
        juego.destroy
      end
    end
  end
end
