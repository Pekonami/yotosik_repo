class AddMarketplaceFeaturesAndRelations < ActiveRecord::Migration[8.1]
  def change
    create_table :carritos do |t|
      t.references :persona, null: false, foreign_key: true
      t.string :estado, null: false, default: "activo"

      t.timestamps
    end

    add_index :carritos, :estado
    add_index :carritos,
              :persona_id,
              unique: true,
              where: "estado = 'activo'",
              name: "index_carritos_on_persona_id_estado_activo"

    create_table :carrito_items do |t|
      t.references :carrito, null: false, foreign_key: true
      t.references :producto, null: false, foreign_key: true
      t.integer :cantidad, null: false, default: 1
      t.integer :precio_snapshot

      t.timestamps
    end

    add_index :carrito_items, [ :carrito_id, :producto_id ], unique: true

    create_table :direcciones do |t|
      t.references :persona, null: false, foreign_key: true
      t.string :alias, null: false
      t.string :calle, null: false
      t.string :numero, null: false
      t.string :comuna, null: false
      t.string :ciudad, null: false
      t.string :region, null: false
      t.string :codigo_postal
      t.string :referencia

      t.timestamps
    end

    add_column :compras, :metodo_entrega, :string, null: false, default: "retiro"
    add_reference :compras, :direccion, foreign_key: { to_table: :direcciones }
    add_column :compras, :costo_envio, :integer, null: false, default: 0
    add_column :compras, :estado, :string, null: false, default: "pendiente"
    add_column :compras, :numero_orden, :string

    add_index :compras, :numero_orden, unique: true
    add_index :compras, :estado

    create_table :juegos do |t|
      t.string :nombre, null: false
      t.integer :steam_app_id
      t.string :genero

      t.timestamps
    end

    add_index :juegos, :nombre
    add_index :juegos, :steam_app_id, unique: true

    create_table :requisitos_juegos do |t|
      t.references :juego, null: false, foreign_key: true
      t.string :preset, null: false
      t.string :resolucion, null: false
      t.integer :fps_objetivo, null: false
      t.string :cpu_referencia
      t.string :gpu_referencia
      t.integer :ram_gb
      t.integer :storage_gb

      t.timestamps
    end

    add_index :requisitos_juegos, [ :juego_id, :preset, :resolucion ], unique: true

    create_table :importaciones_steam do |t|
      t.references :juego, null: false, foreign_key: true
      t.string :url, null: false
      t.string :estado, null: false, default: "pendiente"
      t.text :raw_payload

      t.timestamps
    end

    add_index :importaciones_steam, :estado

    create_table :configuraciones_pc do |t|
      t.references :persona, null: false, foreign_key: true
      t.string :nombre, null: false
      t.text :descripcion
      t.string :estado, null: false, default: "borrador"

      t.timestamps
    end

    add_index :configuraciones_pc, :estado

    create_table :configuracion_items do |t|
      t.references :configuracion_pc,
                   null: false,
                   foreign_key: { to_table: :configuraciones_pc }
      t.references :producto, null: false, foreign_key: true
      t.integer :cantidad, null: false, default: 1
      t.string :rol_componente, null: false

      t.timestamps
    end

    add_index :configuracion_items,
              [ :configuracion_pc_id, :producto_id, :rol_componente ],
              unique: true,
              name: "index_config_items_on_config_pc_producto_rol"

    create_table :recomendaciones do |t|
      t.references :persona, foreign_key: true
      t.references :juego, null: false, foreign_key: true
      t.string :preset, null: false
      t.string :resolucion, null: false
      t.integer :fps_objetivo, null: false

      t.timestamps
    end

    create_table :recomendacion_items do |t|
      t.references :recomendacion, null: false, foreign_key: { to_table: :recomendaciones }
      t.references :producto, null: false, foreign_key: true
      t.text :razon
      t.string :tipo, null: false, default: "base"

      t.timestamps
    end

    create_table :conversaciones do |t|
      t.references :comprador, null: false, foreign_key: { to_table: :personas }
      t.references :vendedor, null: false, foreign_key: { to_table: :personas }
      t.references :producto, foreign_key: true
      t.references :compra, foreign_key: true

      t.timestamps
    end

    add_index :conversaciones, [ :comprador_id, :vendedor_id ]

    create_table :mensajes do |t|
      t.references :conversacion, null: false, foreign_key: { to_table: :conversaciones }
      t.references :emisor, null: false, foreign_key: { to_table: :personas }
      t.text :contenido, null: false
      t.boolean :leido, null: false, default: false

      t.timestamps
    end

    add_index :mensajes, :leido

    create_table :favoritos do |t|
      t.references :persona, null: false, foreign_key: true
      t.references :producto, foreign_key: true
      t.references :configuracion_pc, foreign_key: { to_table: :configuraciones_pc }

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

    create_table :listas_comparacion do |t|
      t.references :persona, foreign_key: true

      t.timestamps
    end

    create_table :lista_comparacion_items do |t|
      t.references :lista_comparacion,
                   null: false,
                   foreign_key: { to_table: :listas_comparacion }
      t.references :producto, null: false, foreign_key: true

      t.timestamps
    end

    add_index :lista_comparacion_items, [ :lista_comparacion_id, :producto_id ], unique: true

    create_table :notificaciones do |t|
      t.references :persona, null: false, foreign_key: true
      t.string :tipo, null: false
      t.jsonb :data, null: false, default: {}
      t.boolean :leida, null: false, default: false

      t.timestamps
    end

    add_index :notificaciones, [ :persona_id, :leida ]

    create_table :resenas_vendedor do |t|
      t.references :vendedor, null: false, foreign_key: { to_table: :personas }
      t.references :comprador, null: false, foreign_key: { to_table: :personas }
      t.references :compra, null: false, foreign_key: true
      t.integer :calificacion, null: false
      t.text :comentario

      t.timestamps
    end

    add_index :resenas_vendedor, [ :comprador_id, :compra_id ], unique: true

    create_table :resenas_plataforma do |t|
      t.references :persona, null: false, foreign_key: true
      t.integer :calificacion, null: false
      t.text :comentario

      t.timestamps
    end

    create_table :tickets_soporte do |t|
      t.references :persona, foreign_key: true
      t.string :correo_contacto, null: false
      t.string :tipo, null: false
      t.text :mensaje, null: false
      t.string :estado, null: false, default: "pendiente"

      t.timestamps
    end

    add_index :tickets_soporte, :estado

    create_table :ticket_respuestas do |t|
      t.references :ticket_soporte, null: false, foreign_key: { to_table: :tickets_soporte }
      t.references :emisor, null: false, foreign_key: { to_table: :personas }
      t.text :mensaje, null: false

      t.timestamps
    end

    add_column :personas, :estado_vendedor, :string, null: false, default: "no_vendedor"
    add_index :personas, :estado_vendedor

    add_column :productos, :descripcion, :text
    add_column :productos, :estado_publicacion, :string, null: false, default: "activo"
    add_column :productos, :condicion, :string, null: false, default: "nuevo"
    add_column :productos, :publicado_at, :datetime

    add_index :productos, :estado_publicacion

    create_table :producto_imagenes do |t|
      t.references :producto, null: false, foreign_key: true
      t.string :url, null: false
      t.integer :orden, null: false, default: 0

      t.timestamps
    end

    add_index :producto_imagenes, [ :producto_id, :orden ]
  end
end
