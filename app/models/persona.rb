require "securerandom"

class Persona < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :omniauthable, omniauth_providers: [ :steam ]

  before_validation :normalizar_correo
  before_validation :normalizar_rut

  has_many :persona_roles, dependent: :destroy
  has_many :roles, through: :persona_roles

  has_many :productos, foreign_key: "vendedor_id", dependent: :destroy
  has_many :detalle_compras_como_vendedor,
           through: :productos,
           source: :detalle_compras
  has_many :carrito_compras, class_name: "CarritoCompra", dependent: :destroy
  has_many :carrito_compra_items, through: :carrito_compras
  has_many :configuraciones_pc, class_name: "ConfiguracionPc", dependent: :destroy
  has_many :recomendaciones, class_name: "Recomendacion", dependent: :nullify
  has_many :importaciones_steam, class_name: "ImportacionSteam", dependent: :nullify
  has_many :steam_juegos, through: :importaciones_steam, source: :juego

  has_many :conversaciones_como_comprador,
           class_name: "Conversacion",
           foreign_key: "comprador_id",
           dependent: :destroy
  has_many :conversaciones_como_vendedor,
           class_name: "Conversacion",
           foreign_key: "vendedor_id",
           dependent: :destroy
  has_many :mensajes_emitidos, class_name: "Mensaje", foreign_key: "emisor_id"

  has_many :notificaciones, class_name: "Notificacion", dependent: :destroy
  has_one_attached :imagen_perfil

  has_many :reclamos_creados, class_name: "Reclamo", foreign_key: "reclamante_id", dependent: :nullify
  has_many :reclamos_como_vendedor, class_name: "Reclamo", foreign_key: "vendedor_id", dependent: :nullify
  has_many :reclamos_investigados, class_name: "Reclamo", foreign_key: "administrador_id", dependent: :nullify

  has_many :resenas_hechas,
           class_name: "ResenaVendedor",
           foreign_key: "comprador_id",
           dependent: :destroy
  has_many :resenas_recibidas,
           class_name: "ResenaVendedor",
           foreign_key: "vendedor_id",
           dependent: :destroy
  has_many :resenas_plataforma, class_name: "ResenaPlataforma", dependent: :destroy

  validates :nombres, presence: true
  validates :apellidos, presence: true

  validates :username,
            presence: true,
            uniqueness: true

  validates :correo_electronico,
            presence: true,
            uniqueness: true,
            format: { with: /\A[^@\s]+@[^@\s]+\z/, message: "correo inválido" }

  validates :numero_telefonico,
            format: { with: /\A\+?\d{8,15}\z/, message: "no es valido" },
            allow_nil: true

  validates :direccion, length: { maximum: 255 }, allow_blank: true

  validates :rut,
            uniqueness: true,
            format: { with: /\A\d{7,8}-[\dkK]\z/, message: "debe tener 7 u 8 dígitos, guion y dígito verificador" },
            allow_blank: true

  validates :estado_vendedor, presence: true
  validates :steam_account_id,
            uniqueness: true,
            format: { with: /\A\d{17}\z/, message: "debe tener 17 digitos" },
            allow_blank: true

  validates :biografia, length: { maximum: 500 }, allow_blank: true
  validates :ciudad, length: { maximum: 80 }, allow_blank: true
  validates :sitio_web,
            format: { with: /\Ahttps?:\/\/[^\s]+\z/, message: "debe comenzar con http:// o https://" },
            allow_blank: true

  validate :imagen_perfil_tipo_y_tamano
  before_validation :normalizar_steam_account_id

  after_create :asignar_rol_cliente

  def asignar_rol_cliente
    rol_cliente = Role.find_by(nombre_rol: "cliente")
    self.roles << rol_cliente if rol_cliente
  end

  def vendedor_habilitado?
    estado_vendedor == "habilitado" || roles.exists?(nombre_rol: [ "vendedor", "administrador" ])
  end

  def administrador?
    roles.exists?(nombre_rol: "administrador")
  end

  def promedio_calificacion_vendedor
    avg = resenas_recibidas.average(:calificacion)
    avg ? avg.round(1).to_f : 0.0
  end

  def self.from_steam_auth(auth)
    steam_account_id = auth.uid.to_s.strip
    profile_name = auth.info&.nickname.presence || auth.info&.name.presence || "Jugador Steam"
    fallback_username = "steam_#{steam_account_id}"
    fallback_email = "steam_#{steam_account_id}@steam.local"
    generated_password = SecureRandom.hex(16)

    persona = find_by(steam_account_id: steam_account_id) || find_by(email: fallback_email)
    persona ||= new(
      steam_account_id: steam_account_id,
      nombres: profile_name,
      apellidos: "Steam",
      username: fallback_username,
      correo_electronico: fallback_email,
      estado_vendedor: "no_vendedor",
      password: generated_password,
      password_confirmation: generated_password
    )

    persona.steam_account_id = steam_account_id
    persona.nombres = profile_name if persona.nombres.blank?
    persona.apellidos = "Steam" if persona.apellidos.blank?
    persona.username = ensure_unique_username(persona, fallback_username)
    persona.correo_electronico = fallback_email if persona.correo_electronico.blank?
    persona.email = persona.correo_electronico
    persona.estado_vendedor ||= "no_vendedor"
    persona.password = generated_password if persona.encrypted_password.blank?
    persona.password_confirmation = persona.password
    persona.save!
    persona
  end


  private

  def normalizar_correo
    correo = correo_electronico.to_s.downcase.strip
    correo = email.to_s.downcase.strip if correo.blank?

    self.correo_electronico = correo
    self.email = correo
  end

  def normalizar_rut
    return if rut.blank?

    valor = rut.to_s.delete(".").delete(" ").upcase
    valor = "#{valor[0...-1]}-#{valor[-1]}" unless valor.include?("-")
    self.rut = valor
  end

  def normalizar_steam_account_id
    return if steam_account_id.blank?

    self.steam_account_id = steam_account_id.to_s.strip
  end

  def imagen_perfil_tipo_y_tamano
    return unless imagen_perfil.attached?

    tipos_permitidos = [ "image/png", "image/jpeg", "image/webp" ]
    unless tipos_permitidos.include?(imagen_perfil.blob.content_type)
      errors.add(:imagen_perfil, "debe ser PNG, JPG/JPEG o WEBP")
    end

    if imagen_perfil.blob.byte_size > 5.megabytes
      errors.add(:imagen_perfil, "debe pesar como maximo 5MB")
    end
  end

  def self.ensure_unique_username(persona, base_username)
    return base_username if persona.username == base_username

    candidate = base_username
    suffix = 1
    while where(username: candidate).where.not(id: persona.id).exists?
      candidate = "#{base_username}_#{suffix}"
      suffix += 1
    end

    candidate
  end
  has_many :resenas_producto_hechas, class_name: "ResenaProducto", foreign_key: "comprador_id", dependent: :destroy
end
