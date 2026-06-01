class ResenaVendedor < ApplicationRecord
  self.table_name = "resenas_vendedor"

  belongs_to :conversacion
  belongs_to :vendedor, class_name: "Persona", foreign_key: "vendedor_id"
  belongs_to :comprador, class_name: "Persona", foreign_key: "comprador_id"

  validates :calificacion, presence: true, inclusion: { in: 1..5 }
  validates :comentario, presence: true
end
