class RemoveLegacyCompraArtifacts < ActiveRecord::Migration[8.1]
  def change
    remove_column :carrito_compra, :compra_legacy_id, :bigint, if_exists: true
    drop_table :compras, if_exists: true
  end
end
