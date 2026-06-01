class CreatePersonaRoles < ActiveRecord::Migration[8.1]
  def change
    create_table :persona_roles do |t|
      t.references :persona, null: false, foreign_key: { to_table: :personas }
      t.references :role, null: false, foreign_key: true

      t.timestamps
    end
  end
end
