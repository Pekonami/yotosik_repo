class CreateReclamos < ActiveRecord::Migration[8.1]
  def change
    create_table :reclamos do |t|
      t.string :titulo, null: false
      t.text :descripcion, null: false
      t.string :tipo, null: false
      t.string :categoria, null: false
      t.string :estado, null: false, default: "pendiente"
      t.string :prioridad, null: false, default: "media"


      t.references :reclamante, null: false, foreign_key: { to_table: :personas }
      t.references :vendedor, null: true, foreign_key: { to_table: :personas }
      t.references :producto, null: true, foreign_key: true
      t.references :detalle_compra, null: true, foreign_key: true
      t.references :administrador, null: true, foreign_key: { to_table: :personas }

      t.text :resultado_investigacion
      t.string :resolucion
      t.text :notas_internas


      t.string :evidencias_urls, array: true, default: [], null: false

      t.timestamps
    end

    add_index :reclamos, :estado
    add_index :reclamos, :tipo
    add_index :reclamos, :prioridad
    add_index :reclamos, :created_at
  end
end
