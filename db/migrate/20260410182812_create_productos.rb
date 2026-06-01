class CreateProductos < ActiveRecord::Migration[8.1]
  def change
    create_table :productos do |t|
      t.references :vendedor, null: false, foreign_key: { to_table: :personas }
      t.references :categoria, null: false, foreign_key: { to_table: :categoria_productos }
      t.references :marca, null: false, foreign_key: true
      t.string :nombre, null: false
      t.integer :precio, null: false
      t.integer :stock, default: 0
      t.integer :rank, default: 0

      t.timestamps
    end
  end
end
