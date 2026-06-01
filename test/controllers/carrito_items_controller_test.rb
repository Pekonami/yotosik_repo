require "test_helper"

class CarritoItemsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @persona = personas(:one)
    @producto = productos(:gpu_rtx)

    sign_in @persona
  end

  test "deberia agregar producto al carrito" do
    post carrito_items_path, params: {
      producto_id: @producto.id,
      cantidad: 1
    }

    assert_redirected_to carrito_path

    carrito = CarritoCompra.activo_para(@persona)

    item = carrito.carrito_compra_items.find_by(producto: @producto)

    assert_not_nil item
    assert_equal 1, item.cantidad
    assert_equal @producto.precio, item.precio_unitario
  end

  test "no deberia agregar mas productos que el stock" do
    assert_no_difference("CarritoCompraItem.count") do
      post carrito_items_path, params: {
        producto_id: @producto.id,
        cantidad: @producto.stock + 100
      }
    end

    assert_redirected_to carrito_path
  end

  test "deberia actualizar cantidad del carrito" do
    carrito = CarritoCompra.activo_para(@persona)

    item = carrito.carrito_compra_items.create!(
      producto: @producto,
      cantidad: 1,
      precio_unitario: @producto.precio
    )

    patch carrito_item_path(item), params: {
      cantidad: 2
    }

    assert_redirected_to carrito_path

    item.reload
    assert_equal 2, item.cantidad
  end

  test "no deberia actualizar cantidad sobre el stock" do
    carrito = CarritoCompra.activo_para(@persona)

    item = carrito.carrito_compra_items.create!(
      producto: @producto,
      cantidad: 1,
      precio_unitario: @producto.precio
    )

    patch carrito_item_path(item), params: {
      cantidad: @producto.stock + 10
    }

    assert_redirected_to carrito_path

    item.reload
    assert_equal 1, item.cantidad
  end

  test "deberia eliminar item del carrito" do
    carrito = CarritoCompra.activo_para(@persona)

    item = carrito.carrito_compra_items.create!(
      producto: @producto,
      cantidad: 1,
      precio_unitario: @producto.precio
    )

    assert_difference("CarritoCompraItem.count", -1) do
      delete carrito_item_path(item)
    end

    assert_redirected_to carrito_path
  end

  test "requiere autenticacion" do
    sign_out @persona

    post carrito_items_path, params: {
      producto_id: @producto.id,
      cantidad: 1
    }

    assert_redirected_to new_persona_session_path
  end
end