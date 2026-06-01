class CreatePersonas < ActiveRecord::Migration[8.1]
  def change
    create_table :personas do |t|
      t.string :nombres, null: false
      t.string :apellidos, null: false
      t.string :username, null: false
      t.string :password_digest, null: false
      t.string :numero_telefonico
      t.string :correo_electronico, null: false

      t.timestamps
    end

    add_index :personas, :username, unique: true
    add_index :personas, :correo_electronico, unique: true
  end
end
