class MakeCompraIdNullableInDetalleCompras < ActiveRecord::Migration[8.1]
  def change
    change_column_null :detalle_compras, :compra_id, true
  end
end
