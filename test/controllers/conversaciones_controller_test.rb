require "test_helper"

class ConversacionesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @comprador = personas(:two)
    @producto = productos(:hp_monitor)
  end

  test "should get index" do
    sign_in @comprador
    get conversaciones_url
    assert_response :success
  end

  test "should create conversacion" do
    sign_in @comprador

    assert_difference("Conversacion.count", 1) do
      post conversaciones_url, params: { producto_id: @producto.id }
    end

    assert_redirected_to conversacion_url(Conversacion.order(:created_at).last)
  end
end
