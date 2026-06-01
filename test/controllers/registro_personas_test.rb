require "test_helper"

class RegistroPersonasTest < ActionDispatch::IntegrationTest
  test "deberia mostrar formulario de registro" do
    get new_persona_registration_path

    assert_response :success
  end

  test "deberia registrar una nueva persona" do
    assert_difference("Persona.count", 1) do
      post persona_registration_path, params: {
        persona: {
          nombres: "Jose",
          apellidos: "Perez",
          username: "jose123",
          correo_electronico: "jose@test.com",
          numero_telefonico: "+56912345678",
          password: "password123",
          password_confirmation: "password123",
          estado_vendedor: "habilitado"
        }
      }
    end

    assert_redirected_to root_path
  end

  test "no deberia registrar persona sin password" do
    assert_no_difference("Persona.count") do
      post persona_registration_path, params: {
        persona: {
          nombres: "Jose",
          apellidos: "Perez",
          username: "jose123",
          correo_electronico: "jose@test.com",
          numero_telefonico: "+56912345678",
          password: "",
          password_confirmation: ""
        }
      }
    end

    assert_response :unprocessable_entity
  end
  
  test "no deberia registrar correo electronico duplicado" do
    persona_existente = personas(:one)

    assert_no_difference("Persona.count") do
      post persona_registration_path, params: {
        persona: {
          nombres: "Pedro",
          apellidos: "Gomez",
          username: "pedro123",
          correo_electronico: persona_existente.correo_electronico,
          password: "password123",
          password_confirmation: "password123",
          estado_vendedor: "habilitado"
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "no deberia registrar username duplicado" do
    persona_existente = personas(:one)

    assert_no_difference("Persona.count") do
      post persona_registration_path, params: {
        persona: {
          nombres: "Pedro",
          apellidos: "Gomez",
          username: persona_existente.username,
          correo_electronico: "nuevo@test.com",
          password: "password123",
          password_confirmation: "password123",
          estado_vendedor: "habilitado"
        }
      }
    end

    assert_response :unprocessable_entity
  end
end