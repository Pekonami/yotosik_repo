class Producto < ApplicationRecord
  belongs_to :vendedor, class_name: "Persona", foreign_key: "vendedor_id"

  has_many :detalle_compras, dependent: :destroy
  has_many :carrito_compra_items, dependent: :destroy
  has_many :carrito_compras, through: :carrito_compra_items
  has_many :configuracion_items, dependent: :destroy
  has_many :configuraciones_pc, through: :configuracion_items, source: :configuracion_pc
  has_many :recomendacion_items, dependent: :destroy
  has_many :conversaciones, class_name: "Conversacion", dependent: :nullify

  validates :nombre, presence: true
  validates :precio, presence: true
  validates :categoria, :marca, :estado_publicacion, :condicion, presence: true
  has_many :resenas_producto, class_name: "ResenaProducto", dependent: :destroy
  validate :imagen_tipo_y_tamano

  def promedio_calificacion
    return if resenas_producto.empty?
    (resenas_producto.average(:calificacion) || 0).round(1)
  end

  has_one_attached :imagen

  private

  def imagen_tipo_y_tamano
    return unless imagen.attached?

    tipos_permitidos = [ "image/png", "image/jpeg", "image/webp" ]
    unless tipos_permitidos.include?(imagen.blob.content_type)
      errors.add(:imagen, "debe ser PNG, JPG/JPEG o WEBP")
    end

    if imagen.blob.byte_size > 5.megabytes
      errors.add(:imagen, "debe pesar como maximo 5MB")
    end
  end
end
