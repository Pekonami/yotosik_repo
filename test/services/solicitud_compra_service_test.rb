require "test_helper"

class SolicitudCompraServiceTest < ActiveSupport::TestCase
  setup do
    @persona = personas(:one)
    @producto = productos(:macbook_air)

    @carrito = CarritoCompra.activo_para(@persona)
    @carrito.carrito_compra_items.destroy_all
    @carrito.update!(total: 0, costo_envio: 0, metodo_entrega: "retiro")

    @item = CarritoCompraItem.create!(
      carrito_compra: @carrito,
      producto: @producto,
      cantidad: 1,
      precio_unitario: @producto.precio
    )
    @carrito.recalcular_total!
  end

  test "crea solicitud de compra desde carrito" do
    service = SolicitudCompraService.new(persona: @persona, metodo_entrega: "retiro")

    assert_difference "CarritoCompra.where(tipo: 'compra').count", 1 do
      compra = service.call
      assert_equal "compra", compra.tipo
      assert_equal "pendiente", compra.estado
      assert_equal 1, compra.detalle_compras.count
    end

    assert_equal 0, @carrito.reload.carrito_compra_items.count
  end

  test "bloquea solicitud con stock insuficiente" do
    @item.reload.update!(cantidad: @producto.stock + 1)

    service = SolicitudCompraService.new(persona: @persona, metodo_entrega: "retiro")

    assert_raises(SolicitudCompraService::StockInsuficienteError) do
      service.call
    end
  end

  test "separa compras por vendedor y mantiene estados independientes" do
    producto_otro_vendedor = productos(:thinkpad_x1)

    CarritoCompraItem.create!(
      carrito_compra: @carrito,
      producto: producto_otro_vendedor,
      cantidad: 1,
      precio_unitario: producto_otro_vendedor.precio
    )

    service = SolicitudCompraService.new(persona: @persona, metodo_entrega: "retiro")

    assert_difference "CarritoCompra.where(tipo: 'compra').count", 2 do
      resultado = service.call
      compras = Array(resultado)

      assert_equal 2, compras.size
      compras.each do |compra|
        vendedores = compra.detalle_compras.includes(:producto).map { |detalle| detalle.producto.vendedor_id }.uniq
        assert_equal 1, vendedores.size
        assert_equal "pendiente", compra.estado
      end

      compra_a, compra_b = compras.sort_by(&:id)
      compra_a.update!(estado: "rechazada")

      assert_equal "rechazada", compra_a.reload.estado
      assert_equal "pendiente", compra_b.reload.estado
    end
  end
end
