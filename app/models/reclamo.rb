class Reclamo < ApplicationRecord
  TIPOS = %w[vendedor plataforma].freeze
  CATEGORIAS_VENDEDOR = [
    "Producto_dañado",
    "Descripción_engañosa",
    "No_llega",
    "Comunicación_deficiente",
    "Otros:_vendedor"
  ].freeze
  CATEGORIAS_PLATAFORMA = [
    "Bug_plataforma",
    "Cobro_erróneo",
    "Cuenta_comprometida",
    "Comportamiento_fraudulento",
    "Otros:_plataforma"
  ].freeze

  ESTADOS = %w[pendiente revision resuelto rechazado].freeze
  PRIORIDADES = %w[baja media alta].freeze
  RESOLUCIONES = %w[reembolso reemplazo amonestacion nada otro].freeze


  before_validation :normalize_and_set_defaults

  belongs_to :reclamante, class_name: "Persona", foreign_key: "reclamante_id"
  belongs_to :vendedor, class_name: "Persona", foreign_key: "vendedor_id", optional: true
  belongs_to :producto, optional: true
  belongs_to :detalle_compra, optional: true
  belongs_to :administrador, class_name: "Persona", foreign_key: "administrador_id", optional: true

  has_many :comentarios_reclamo, dependent: :destroy

  validates :titulo, presence: true, length: { minimum: 10, maximum: 150 }
  validates :descripcion, presence: true, length: { minimum: 20, maximum: 2000 }
  validates :tipo, presence: true, inclusion: { in: TIPOS }
  validates :categoria, presence: true
  validates :estado, inclusion: { in: ESTADOS }, allow_blank: true
  validates :prioridad, inclusion: { in: PRIORIDADES }, allow_blank: true
  validates :reclamante_id, presence: true

  validate :vendedor_presente_si_tipo_vendedor
  validate :categoria_valida_para_tipo

  scope :pendientes, -> { where(estado: "pendiente") }
  scope :en_revision, -> { where(estado: "revision") }
  scope :resueltos, -> { where(estado: "resuelto") }
  scope :recientes, -> { order(created_at: :desc) }
  scope :de_usuario, ->(persona_id) { where("reclamante_id = :id OR vendedor_id = :id", id: persona_id) }

  private

  def normalize_and_set_defaults
    self.tipo = tipo.to_s.strip.downcase if tipo.present?
    self.estado = estado.to_s.strip.downcase if estado.present?
    self.prioridad = prioridad.to_s.strip.downcase if prioridad.present?

    self.estado = "pendiente" if estado.blank?
    self.prioridad = "media" if prioridad.blank?
  end

  def categorias_disponibles
    tipo == "vendedor" ? CATEGORIAS_VENDEDOR : CATEGORIAS_PLATAFORMA
  end

  def agregar_evidencia_url(url)
    self.evidencias_urls ||= []
    self.evidencias_urls << url unless evidencias_urls.include?(url)
    save
  end

  private

  def vendedor_presente_si_tipo_vendedor
    if tipo == "vendedor" && vendedor_id.blank?
      errors.add(:vendedor_id, "debe especificarse para reclamos contra un vendedor")
    end
  end

  def categoria_valida_para_tipo
    return if categoria.blank?
    validas = categorias_disponibles
    errors.add(:categoria, "no válida para el tipo") unless validas.include?(categoria)
  end
end
