class CreateCategoriaProductos < ActiveRecord::Migration[8.1]
  def change
    create_table :categoria_productos do |t|
      t.string :nombre, null: false

      t.timestamps
    end
  end
end
