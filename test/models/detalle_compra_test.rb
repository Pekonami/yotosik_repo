require "test_helper"

class DetalleCompraTest < ActiveSupport::TestCase
  test "crea detalle_compra valido" do
    detalle = DetalleCompra.new(
      carrito_compra: carrito_compra(:compra_juan),
      producto: productos(:macbook_air),
      cantidad: 1,
      precio_unitario: 1200000
    )

    assert detalle.save
  end

  test "falla sin carrito_compra" do
    detalle = DetalleCompra.new(
      producto: productos(:macbook_air),
      cantidad: 1,
      precio_unitario: 1200000
    )

    assert_not detalle.save
  end

  test "falla sin producto" do
    detalle = DetalleCompra.new(
      carrito_compra: carrito_compra(:compra_juan),
      cantidad: 1,
      precio_unitario: 1200000
    )

    assert_not detalle.save
  end

  test "falla sin cantidad" do
    detalle = DetalleCompra.new(
      carrito_compra: carrito_compra(:compra_juan),
      producto: productos(:macbook_air),
      precio_unitario: 1200000
    )

    assert_not detalle.save
  end


  test "falla con cantidad invalida" do
    detalle = DetalleCompra.new(
      carrito_compra: carrito_compra(:compra_juan),
      producto: productos(:macbook_air),
      cantidad: 0,
      precio_unitario: 1200000
    )

    assert_not detalle.save
  end

  test "falla sin precio_unitario" do
    detalle = DetalleCompra.new(
      carrito_compra: carrito_compra(:compra_juan),
      producto: productos(:macbook_air),
      cantidad: 1
    )

    assert_not detalle.save
  end

  test "pertenece a carrito_compra y producto" do
    detalle = detalle_compras(:detalle_1)

    assert_not_nil detalle.carrito_compra
    assert_not_nil detalle.producto
  end
end
