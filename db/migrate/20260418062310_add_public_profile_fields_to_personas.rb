class AddPublicProfileFieldsToPersonas < ActiveRecord::Migration[8.1]
  def change
    add_column :personas, :biografia, :text
    add_column :personas, :ciudad, :string
    add_column :personas, :sitio_web, :string
  end
end
