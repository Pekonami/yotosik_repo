class DropFavoritos < ActiveRecord::Migration[8.1]
  def up
    drop_table :favoritos, if_exists: true
  end

  def down
    create_table :favoritos do |t|
      t.references :persona, null: false, foreign_key: true
      t.references :producto, null: true, foreign_key: true
      t.references :configuracion_pc,
                   null: true,
                   foreign_key: { to_table: :configuraciones_pc }

      t.timestamps
    end

    add_index :favoritos,
              [ :persona_id, :producto_id ],
              unique: true,
              where: "producto_id IS NOT NULL",
              name: "index_favoritos_on_persona_y_producto"
    add_index :favoritos,
              [ :persona_id, :configuracion_pc_id ],
              unique: true,
              where: "configuracion_pc_id IS NOT NULL",
              name: "index_favoritos_on_persona_y_configuracion"
  end
end
