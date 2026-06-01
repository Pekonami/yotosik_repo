require "test_helper"

class PerfilesControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get perfil_publico_url(username: "juan123")
    assert_response :success
  end

  test "acepta username con punto" do
    persona = Persona.create!(
      nombres: "Anibal",
      apellidos: "Tebes",
      username: "anibal.tebes",
      correo_electronico: "anibal.tebes@test.com",
      password: "12345678"
    )

    get perfil_publico_url(username: persona.username)

    assert_response :success
  end
end
