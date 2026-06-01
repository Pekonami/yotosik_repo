class AddSteamAccountToPersonasAndImportaciones < ActiveRecord::Migration[8.1]
  def change
    add_column :personas, :steam_account_id, :string
    add_index :personas, :steam_account_id, unique: true, where: "steam_account_id IS NOT NULL"

    add_reference :importaciones_steam, :persona, foreign_key: true, index: false
    add_index :importaciones_steam, :persona_id
  end
end