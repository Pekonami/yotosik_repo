class EmbedCategoriaYMarcaEnProductos < ActiveRecord::Migration[8.1]
  def up
    add_column :productos, :categoria, :string
    add_column :productos, :marca, :string

    execute <<~SQL.squish
      UPDATE productos
      SET categoria = categoria_productos.nombre
      FROM categoria_productos
      WHERE productos.categoria_id = categoria_productos.id
    SQL

    execute <<~SQL.squish
      UPDATE productos
      SET marca = marcas.nombre
      FROM marcas
      WHERE productos.marca_id = marcas.id
    SQL

    change_column_null :productos, :categoria, false
    change_column_null :productos, :marca, false

    add_index :productos, :categoria
    add_index :productos, :marca

    remove_foreign_key :productos, column: :categoria_id if foreign_key_exists?(:productos, column: :categoria_id)
    remove_foreign_key :productos, :marcas if foreign_key_exists?(:productos, :marcas)

    remove_column :productos, :categoria_id, :bigint
    remove_column :productos, :marca_id, :bigint

    drop_table :categoria_productos, if_exists: true
    drop_table :marcas, if_exists: true
  end

  def down
    create_table :categoria_productos do |t|
      t.string :nombre, null: false
      t.timestamps
    end

    create_table :marcas do |t|
      t.string :nombre, null: false
      t.timestamps
    end

    add_index :marcas, :nombre, unique: true
    add_index :categoria_productos, :nombre, unique: true

    add_reference :productos,
                  :categoria,
                  null: true,
                  foreign_key: { to_table: :categoria_productos }
    add_reference :productos, :marca, null: true, foreign_key: true

    execute <<~SQL.squish
      INSERT INTO categoria_productos (nombre, created_at, updated_at)
      SELECT DISTINCT productos.categoria, NOW(), NOW()
      FROM productos
      WHERE productos.categoria IS NOT NULL
    SQL

    execute <<~SQL.squish
      INSERT INTO marcas (nombre, created_at, updated_at)
      SELECT DISTINCT productos.marca, NOW(), NOW()
      FROM productos
      WHERE productos.marca IS NOT NULL
    SQL

    execute <<~SQL.squish
      UPDATE productos
      SET categoria_id = categoria_productos.id
      FROM categoria_productos
      WHERE productos.categoria = categoria_productos.nombre
    SQL

    execute <<~SQL.squish
      UPDATE productos
      SET marca_id = marcas.id
      FROM marcas
      WHERE productos.marca = marcas.nombre
    SQL

    change_column_null :productos, :categoria_id, false
    change_column_null :productos, :marca_id, false

    remove_index :productos, :categoria if index_exists?(:productos, :categoria)
    remove_index :productos, :marca if index_exists?(:productos, :marca)

    remove_column :productos, :categoria, :string
    remove_column :productos, :marca, :string
  end
end
