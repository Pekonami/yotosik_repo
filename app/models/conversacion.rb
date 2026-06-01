class Conversacion < ApplicationRecord
  self.table_name = "conversaciones"

  belongs_to :comprador, class_name: "Persona", foreign_key: "comprador_id"
  belongs_to :vendedor, class_name: "Persona", foreign_key: "vendedor_id"
  belongs_to :producto, optional: true
  belongs_to :carrito_compra, optional: true

  has_many :mensajes, dependent: :destroy
end
