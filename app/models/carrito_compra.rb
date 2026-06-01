class CarritoCompra < ApplicationRecord
  self.table_name = "carrito_compra"

  belongs_to :persona
  has_many :conversaciones, class_name: "Conversacion", dependent: :nullify
  has_many :detalle_compras, dependent: :destroy

  has_many :carrito_compra_items, dependent: :destroy
  has_many :productos, through: :carrito_compra_items

  validates :tipo, :estado, :metodo_entrega, presence: true

  scope :carritos, -> { where(tipo: "carrito") }
  scope :compras, -> { where(tipo: "compra") }

  def self.activo_para(persona)
    find_or_create_by!(persona: persona, tipo: "carrito", estado: "activo") do |carrito|
      carrito.metodo_entrega = "retiro"
      carrito.costo_envio = 0
      carrito.total = 0
      carrito.direccion = persona.direccion
    end
  end

  def recalcular_total!
    suma_items = carrito_compra_items.sum("cantidad * precio_unitario")
    update!(total: suma_items + costo_envio.to_i)
  end

  def firma_items_desde_detalle
    detalle_compras.order(:producto_id).map { |detalle| "#{detalle.producto_id}:#{detalle.cantidad}" }.join("|")
  end
end
