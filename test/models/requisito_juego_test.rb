require "test_helper"

class RequisitoJuegoTest < ActiveSupport::TestCase
  test "no es valido sin preset" do
    requisito = RequisitoJuego.new(
      resolucion: "1920x1080",
      fps_objetivo: 60,
      juego: juegos(:minecraft)
    )
    assert_not requisito.valid?
  end

  test "asociacion con juego funciona" do
    requisito = requisitos_juegos(:minecraft_recomendados)
    assert_equal "Minecraft", requisito.juego.nombre
  end
end
