require "test_helper"

class ProductosControllerTest < ActionDispatch::IntegrationTest
  test "deberia mostrar productos" do
    get productos_path

    assert_response :success
  end

  test "deberia buscar productos por nombre" do
    producto = productos(:gpu_rtx)

    get productos_path, params: {
      q: producto.nombre
    }

    assert_response :success
    assert_match producto.nombre, response.body
  end

  test "no deberia mostrar productos que no coinciden" do
    producto = productos(:gpu_rtx)

    get productos_path, params: {
      q: "producto_inexistente_123"
    }

    assert_response :success
    assert_no_match producto.nombre, response.body
  end
end