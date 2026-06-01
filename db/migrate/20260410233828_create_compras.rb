class CreateCompras < ActiveRecord::Migration[8.1]
  def change
    create_table :compras do |t|
      t.references :cliente, null: false, foreign_key: { to_table: :personas }
      t.integer :total, null: false
      t.datetime :fecha, null: false

      t.timestamps
    end
  end
end
