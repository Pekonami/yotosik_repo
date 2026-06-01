# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_01_000000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "carrito_compra", force: :cascade do |t|
    t.bigint "carrito_legacy_id"
    t.integer "costo_envio", default: 0, null: false
    t.datetime "created_at", null: false
    t.string "direccion"
    t.string "estado", default: "activo", null: false
    t.datetime "fecha"
    t.string "metodo_entrega", default: "retiro", null: false
    t.string "numero_orden"
    t.bigint "persona_id", null: false
    t.string "tipo", default: "carrito", null: false
    t.integer "total", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["carrito_legacy_id"], name: "index_carrito_compra_on_carrito_legacy_id", unique: true, where: "(carrito_legacy_id IS NOT NULL)"
    t.index ["estado"], name: "index_carrito_compra_on_estado"
    t.index ["numero_orden"], name: "index_carrito_compra_on_numero_orden", unique: true, where: "(numero_orden IS NOT NULL)"
    t.index ["persona_id"], name: "index_carrito_compra_on_persona_activo", unique: true, where: "(((tipo)::text = 'carrito'::text) AND ((estado)::text = 'activo'::text))"
    t.index ["persona_id"], name: "index_carrito_compra_on_persona_id"
    t.index ["tipo"], name: "index_carrito_compra_on_tipo"
  end

  create_table "carrito_compra_items", force: :cascade do |t|
    t.integer "cantidad", default: 1, null: false
    t.bigint "carrito_compra_id", null: false
    t.datetime "created_at", null: false
    t.integer "precio_unitario"
    t.bigint "producto_id", null: false
    t.datetime "updated_at", null: false
    t.index ["carrito_compra_id", "producto_id"], name: "idx_on_carrito_compra_id_producto_id_1f02e8761e", unique: true
    t.index ["carrito_compra_id"], name: "index_carrito_compra_items_on_carrito_compra_id"
    t.index ["producto_id"], name: "index_carrito_compra_items_on_producto_id"
  end

  create_table "configuracion_items", force: :cascade do |t|
    t.integer "cantidad", default: 1, null: false
    t.bigint "configuracion_pc_id", null: false
    t.datetime "created_at", null: false
    t.bigint "producto_id", null: false
    t.string "rol_componente", null: false
    t.datetime "updated_at", null: false
    t.index ["configuracion_pc_id", "producto_id", "rol_componente"], name: "index_config_items_on_config_pc_producto_rol", unique: true
    t.index ["configuracion_pc_id"], name: "index_configuracion_items_on_configuracion_pc_id"
    t.index ["producto_id"], name: "index_configuracion_items_on_producto_id"
  end

  create_table "configuraciones_pc", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "descripcion"
    t.string "estado", default: "borrador", null: false
    t.string "nombre", null: false
    t.bigint "persona_id", null: false
    t.datetime "updated_at", null: false
    t.index ["estado"], name: "index_configuraciones_pc_on_estado"
    t.index ["persona_id"], name: "index_configuraciones_pc_on_persona_id"
  end

  create_table "conversaciones", force: :cascade do |t|
    t.bigint "carrito_compra_id"
    t.bigint "comprador_id", null: false
    t.datetime "created_at", null: false
    t.bigint "producto_id"
    t.datetime "updated_at", null: false
    t.bigint "vendedor_id", null: false
    t.index ["carrito_compra_id"], name: "index_conversaciones_on_carrito_compra_id"
    t.index ["comprador_id", "vendedor_id"], name: "index_conversaciones_on_comprador_id_and_vendedor_id"
    t.index ["comprador_id"], name: "index_conversaciones_on_comprador_id"
    t.index ["producto_id"], name: "index_conversaciones_on_producto_id"
    t.index ["vendedor_id"], name: "index_conversaciones_on_vendedor_id"
  end

  create_table "detalle_compras", force: :cascade do |t|
    t.integer "cantidad", null: false
    t.bigint "carrito_compra_id"
    t.datetime "created_at", null: false
    t.integer "precio_unitario", null: false
    t.bigint "producto_id", null: false
    t.datetime "updated_at", null: false
    t.index ["carrito_compra_id"], name: "index_detalle_compras_on_carrito_compra_id"
    t.index ["producto_id"], name: "index_detalle_compras_on_producto_id"
  end

  create_table "importaciones_steam", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "estado", default: "pendiente", null: false
    t.bigint "juego_id", null: false
    t.bigint "persona_id"
    t.text "raw_payload"
    t.datetime "updated_at", null: false
    t.string "url", null: false
    t.index ["estado"], name: "index_importaciones_steam_on_estado"
    t.index ["juego_id"], name: "index_importaciones_steam_on_juego_id"
    t.index ["persona_id"], name: "index_importaciones_steam_on_persona_id"
  end

  create_table "juegos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "genero"
    t.string "nombre", null: false
    t.integer "steam_app_id"
    t.datetime "updated_at", null: false
    t.index ["nombre"], name: "index_juegos_on_nombre"
    t.index ["steam_app_id"], name: "index_juegos_on_steam_app_id", unique: true
  end

  create_table "mensajes", force: :cascade do |t|
    t.text "contenido", null: false
    t.bigint "conversacion_id", null: false
    t.datetime "created_at", null: false
    t.bigint "emisor_id", null: false
    t.boolean "leido", default: false, null: false
    t.datetime "updated_at", null: false
    t.index ["conversacion_id"], name: "index_mensajes_on_conversacion_id"
    t.index ["emisor_id"], name: "index_mensajes_on_emisor_id"
    t.index ["leido"], name: "index_mensajes_on_leido"
  end

  create_table "notificaciones", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.jsonb "data", default: {}, null: false
    t.boolean "leida", default: false, null: false
    t.bigint "persona_id", null: false
    t.string "tipo", null: false
    t.datetime "updated_at", null: false
    t.index ["persona_id", "leida"], name: "index_notificaciones_on_persona_id_and_leida"
    t.index ["persona_id"], name: "index_notificaciones_on_persona_id"
  end

  create_table "persona_roles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "persona_id", null: false
    t.bigint "role_id", null: false
    t.datetime "updated_at", null: false
    t.index ["persona_id"], name: "index_persona_roles_on_persona_id"
    t.index ["role_id"], name: "index_persona_roles_on_role_id"
  end

  create_table "personas", force: :cascade do |t|
    t.string "apellidos", null: false
    t.text "biografia"
    t.string "ciudad"
    t.string "correo_electronico", null: false
    t.datetime "created_at", null: false
    t.string "direccion"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "estado_vendedor", default: "no_vendedor", null: false
    t.string "nombres", null: false
    t.string "numero_telefonico"
    t.string "password_digest"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "rut"
    t.string "sitio_web"
    t.string "steam_account_id"
    t.datetime "updated_at", null: false
    t.string "username", null: false
    t.index ["correo_electronico"], name: "index_personas_on_correo_electronico", unique: true
    t.index ["email"], name: "index_personas_on_email", unique: true
    t.index ["estado_vendedor"], name: "index_personas_on_estado_vendedor"
    t.index ["reset_password_token"], name: "index_personas_on_reset_password_token", unique: true
    t.index ["rut"], name: "index_personas_on_rut_unique_present", unique: true, where: "((rut IS NOT NULL) AND ((rut)::text <> ''::text))"
    t.index ["steam_account_id"], name: "index_personas_on_steam_account_id", unique: true, where: "(steam_account_id IS NOT NULL)"
    t.index ["username"], name: "index_personas_on_username", unique: true
  end

  create_table "productos", force: :cascade do |t|
    t.string "categoria", null: false
    t.string "condicion", default: "nuevo", null: false
    t.datetime "created_at", null: false
    t.text "descripcion"
    t.string "estado_publicacion", default: "activo", null: false
    t.string "marca", null: false
    t.string "nombre", null: false
    t.integer "precio", null: false
    t.datetime "publicado_at"
    t.integer "rank", default: 0
    t.integer "stock", default: 0
    t.datetime "updated_at", null: false
    t.bigint "vendedor_id", null: false
    t.index ["categoria"], name: "index_productos_on_categoria"
    t.index ["estado_publicacion"], name: "index_productos_on_estado_publicacion"
    t.index ["marca"], name: "index_productos_on_marca"
    t.index ["vendedor_id"], name: "index_productos_on_vendedor_id"
  end

  create_table "reclamos", force: :cascade do |t|
    t.bigint "administrador_id"
    t.string "categoria", null: false
    t.datetime "created_at", null: false
    t.text "descripcion", null: false
    t.bigint "detalle_compra_id"
    t.string "estado", default: "pendiente", null: false
    t.string "evidencias_urls", default: [], null: false, array: true
    t.text "notas_internas"
    t.string "prioridad", default: "media", null: false
    t.bigint "producto_id"
    t.bigint "reclamante_id", null: false
    t.string "resolucion"
    t.text "resultado_investigacion"
    t.string "tipo", null: false
    t.string "titulo", null: false
    t.datetime "updated_at", null: false
    t.bigint "vendedor_id"
    t.index ["administrador_id"], name: "index_reclamos_on_administrador_id"
    t.index ["created_at"], name: "index_reclamos_on_created_at"
    t.index ["detalle_compra_id"], name: "index_reclamos_on_detalle_compra_id"
    t.index ["estado"], name: "index_reclamos_on_estado"
    t.index ["prioridad"], name: "index_reclamos_on_prioridad"
    t.index ["producto_id"], name: "index_reclamos_on_producto_id"
    t.index ["reclamante_id"], name: "index_reclamos_on_reclamante_id"
    t.index ["tipo"], name: "index_reclamos_on_tipo"
    t.index ["vendedor_id"], name: "index_reclamos_on_vendedor_id"
  end

  create_table "recomendacion_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "producto_id", null: false
    t.text "razon"
    t.bigint "recomendacion_id", null: false
    t.string "tipo", default: "base", null: false
    t.datetime "updated_at", null: false
    t.index ["producto_id"], name: "index_recomendacion_items_on_producto_id"
    t.index ["recomendacion_id"], name: "index_recomendacion_items_on_recomendacion_id"
  end

  create_table "recomendaciones", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "fps_objetivo", null: false
    t.bigint "juego_id", null: false
    t.bigint "persona_id"
    t.string "preset", null: false
    t.string "resolucion", null: false
    t.datetime "updated_at", null: false
    t.index ["juego_id"], name: "index_recomendaciones_on_juego_id"
    t.index ["persona_id"], name: "index_recomendaciones_on_persona_id"
  end

  create_table "requisitos_juegos", force: :cascade do |t|
    t.string "cpu_referencia"
    t.datetime "created_at", null: false
    t.integer "fps_objetivo", null: false
    t.string "gpu_referencia"
    t.bigint "juego_id", null: false
    t.string "preset", null: false
    t.integer "ram_gb"
    t.string "resolucion", null: false
    t.integer "storage_gb"
    t.datetime "updated_at", null: false
    t.index ["juego_id", "preset", "resolucion"], name: "index_requisitos_juegos_on_juego_id_and_preset_and_resolucion", unique: true
    t.index ["juego_id"], name: "index_requisitos_juegos_on_juego_id"
  end

  create_table "resenas_plataforma", force: :cascade do |t|
    t.integer "calificacion", null: false
    t.text "comentario"
    t.datetime "created_at", null: false
    t.bigint "persona_id", null: false
    t.datetime "updated_at", null: false
    t.index ["persona_id"], name: "index_resenas_plataforma_on_persona_id"
  end

  create_table "resenas_producto", force: :cascade do |t|
    t.boolean "aprobada", default: true, null: false
    t.integer "calificacion", default: 5, null: false
    t.text "comentario"
    t.bigint "comprador_id", null: false
    t.datetime "created_at", null: false
    t.bigint "producto_id", null: false
    t.string "titulo"
    t.datetime "updated_at", null: false
    t.index ["comprador_id"], name: "index_resenas_producto_on_comprador_id"
    t.index ["producto_id"], name: "index_resenas_producto_on_producto_id"
  end

  create_table "resenas_vendedor", force: :cascade do |t|
    t.integer "calificacion", null: false
    t.bigint "carrito_compra_id"
    t.text "comentario"
    t.bigint "comprador_id", null: false
    t.bigint "conversacion_id"
    t.datetime "created_at", null: false
    t.string "titulo"
    t.datetime "updated_at", null: false
    t.bigint "vendedor_id", null: false
    t.index ["carrito_compra_id"], name: "index_resenas_vendedor_on_carrito_compra_id"
    t.index ["comprador_id"], name: "index_resenas_vendedor_on_comprador_id"
    t.index ["vendedor_id"], name: "index_resenas_vendedor_on_vendedor_id"
  end

  create_table "roles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nombre_rol", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "carrito_compra", "personas", on_delete: :cascade
  add_foreign_key "carrito_compra_items", "carrito_compra", on_delete: :cascade
  add_foreign_key "carrito_compra_items", "productos"
  add_foreign_key "configuracion_items", "configuraciones_pc", column: "configuracion_pc_id"
  add_foreign_key "configuracion_items", "productos"
  add_foreign_key "configuraciones_pc", "personas"
  add_foreign_key "conversaciones", "carrito_compra"
  add_foreign_key "conversaciones", "personas", column: "comprador_id"
  add_foreign_key "conversaciones", "personas", column: "vendedor_id"
  add_foreign_key "conversaciones", "productos"
  add_foreign_key "detalle_compras", "carrito_compra"
  add_foreign_key "detalle_compras", "productos"
  add_foreign_key "importaciones_steam", "juegos"
  add_foreign_key "importaciones_steam", "personas"
  add_foreign_key "mensajes", "conversaciones"
  add_foreign_key "mensajes", "personas", column: "emisor_id"
  add_foreign_key "notificaciones", "personas"
  add_foreign_key "persona_roles", "personas"
  add_foreign_key "persona_roles", "roles"
  add_foreign_key "productos", "personas", column: "vendedor_id"
  add_foreign_key "reclamos", "detalle_compras"
  add_foreign_key "reclamos", "personas", column: "administrador_id"
  add_foreign_key "reclamos", "personas", column: "reclamante_id"
  add_foreign_key "reclamos", "personas", column: "vendedor_id"
  add_foreign_key "reclamos", "productos"
  add_foreign_key "recomendacion_items", "productos"
  add_foreign_key "recomendacion_items", "recomendaciones", column: "recomendacion_id"
  add_foreign_key "recomendaciones", "juegos"
  add_foreign_key "recomendaciones", "personas"
  add_foreign_key "requisitos_juegos", "juegos"
  add_foreign_key "resenas_plataforma", "personas"
  add_foreign_key "resenas_producto", "personas", column: "comprador_id"
  add_foreign_key "resenas_producto", "productos"
  add_foreign_key "resenas_vendedor", "carrito_compra"
  add_foreign_key "resenas_vendedor", "conversaciones"
  add_foreign_key "resenas_vendedor", "personas", column: "comprador_id"
  add_foreign_key "resenas_vendedor", "personas", column: "vendedor_id"
end
