class ResenaProducto < ApplicationRecord
  self.table_name = "resenas_producto"

  belongs_to :producto
  belongs_to :comprador, class_name: "Persona"

  validates :calificacion, presence: true, inclusion: { in: 1..5 }
  validates :comentario, presence: true
end
