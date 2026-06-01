require "test_helper"

class JuegosControllerTest < ActionDispatch::IntegrationTest
  test "deberia mostrar listado de juegos" do
    get juegos_path

    assert_response :success
  end

  test "deberia mostrar un juego en especifico" do
    juego = juegos(:minecraft)

    get juego_path(juego)

    assert_response :success
    assert_match juego.nombre, response.body
  end

  test "deberia buscar juegos por nombre" do
    juego = juegos(:minecraft)

    get juegos_path, params: {
      q: juego.nombre
    }

    assert_response :success
    assert_match juego.nombre, response.body
  end

  test "deberia buscar juegos por genero" do
    juego = juegos(:minecraft)

    get juegos_path, params: {
      genero: juego.genero
    }
    assert_response :success
    assert_match juego.nombre, response.body
  end

  test "no deberia mostrar juegos inexistentes" do
    juego = juegos(:minecraft)

    get juegos_path, params: {
      q: "nfdisanfianfaiga"
    }
    assert_response :success
    assert_no_match juego.nombre, response.body
  end
end