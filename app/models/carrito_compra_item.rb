class CarritoCompraItem < ApplicationRecord
  self.table_name = "carrito_compra_items"

  belongs_to :carrito_compra, class_name: "CarritoCompra", foreign_key: "carrito_compra_id"
  belongs_to :producto

  validates :cantidad, presence: true, numericality: { greater_than: 0 }
end
