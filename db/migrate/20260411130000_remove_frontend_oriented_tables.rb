class RemoveFrontendOrientedTables < ActiveRecord::Migration[8.1]
  def change
    drop_table :lista_comparacion_items, if_exists: true
    drop_table :listas_comparacion, if_exists: true
    drop_table :ticket_respuestas, if_exists: true
    drop_table :tickets_soporte, if_exists: true
    drop_table :producto_imagenes, if_exists: true
  end
end
