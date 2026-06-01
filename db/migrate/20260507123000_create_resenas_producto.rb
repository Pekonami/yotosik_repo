class CreateResenasProducto < ActiveRecord::Migration[7.0]
  def change
    create_table :resenas_producto do |t|
      t.references :producto, null: false, foreign_key: true
      t.references :comprador, null: false, foreign_key: { to_table: :personas }
      t.integer :calificacion, null: false, default: 5
      t.string :titulo
      t.text :comentario
      t.boolean :aprobada, null: false, default: true
      t.timestamps
    end
  end
end
