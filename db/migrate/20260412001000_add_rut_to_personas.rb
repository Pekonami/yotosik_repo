class AddRutToPersonas < ActiveRecord::Migration[8.1]
  def change
    add_column :personas, :rut, :string

    add_index :personas,
              :rut,
              unique: true,
              where: "rut IS NOT NULL AND rut <> ''",
              name: "index_personas_on_rut_unique_present"
  end
end
