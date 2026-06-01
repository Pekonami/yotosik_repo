require "test_helper"

class CarritosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @persona = personas(:one)
    sign_in @persona
  end

  test "deberia mostrar carrito" do
    get carrito_url

    assert_response :success
  end

  test "requiere autenticacion" do
    sign_out @persona

    get carrito_url

    assert_redirected_to new_persona_session_path
  end
end
