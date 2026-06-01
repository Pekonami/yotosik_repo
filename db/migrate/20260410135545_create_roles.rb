class CreateRoles < ActiveRecord::Migration[8.1]
  def change
    create_table :roles do |t|
      t.string :nombre_rol, null: false

      t.timestamps
    end
  end
end
