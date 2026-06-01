class CreateDetalleCompras < ActiveRecord::Migration[8.1]
  def change
    create_table :detalle_compras do |t|
      t.references :compra, null: false, foreign_key: true
      t.references :producto, null: false, foreign_key: true
      t.integer :cantidad, null: false
      t.integer :precio_unitario, null: false

      t.timestamps
    end
  end
end
