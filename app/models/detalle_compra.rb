class DetalleCompra < ApplicationRecord
  belongs_to :carrito_compra
  belongs_to :producto

  validates :precio_unitario, presence: true
  validates :cantidad, presence: true, numericality: { greater_than: 0 }
end
