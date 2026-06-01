class AddCarritoCompraIdToDetalleCompras < ActiveRecord::Migration[8.1]
  def change
    add_reference :detalle_compras, :carrito_compra, foreign_key: { to_table: :carrito_compra }
  end
end
