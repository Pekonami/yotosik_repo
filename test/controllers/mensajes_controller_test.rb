require "test_helper"

class MensajesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @conversacion = conversaciones(:macbook_chat)
  end

  test "should create mensaje" do
    sign_in personas(:two)

    assert_difference("Mensaje.count", 1) do
      post conversacion_mensajes_url(@conversacion), params: { mensaje: { contenido: "Hola!" } }
    end

    assert_redirected_to conversacion_url(@conversacion)
  end
end
