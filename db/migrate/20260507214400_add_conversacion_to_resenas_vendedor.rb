class AddConversacionToResenasVendedor < ActiveRecord::Migration[7.0]
  def change
    unless column_exists?(:resenas_vendedor, :conversacion_id)
      add_column :resenas_vendedor, :conversacion_id, :bigint
    end

    unless column_exists?(:resenas_vendedor, :titulo)
      add_column :resenas_vendedor, :titulo, :string
    end

    unless foreign_key_exists?(:resenas_vendedor, :conversaciones)
      add_foreign_key :resenas_vendedor, :conversaciones, column: :conversacion_id
    end
  end
end
