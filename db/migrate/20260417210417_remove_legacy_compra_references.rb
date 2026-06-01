class RemoveLegacyCompraReferences < ActiveRecord::Migration[8.1]
  def change
    # Remove foreign key and column from detalle_compras
    remove_foreign_key :detalle_compras, :compras, if_exists: true
    remove_column :detalle_compras, :compra_id, :bigint, if_exists: true

    # Remove foreign key and column from conversaciones
    remove_foreign_key :conversaciones, :compras, if_exists: true
    remove_column :conversaciones, :compra_id, :bigint, if_exists: true

    # Remove foreign key and column from resenas_vendedor
    remove_foreign_key :resenas_vendedor, :compras, if_exists: true
    remove_column :resenas_vendedor, :compra_id, :bigint, if_exists: true
  end
end
