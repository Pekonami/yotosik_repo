class ConfiguracionPc < ApplicationRecord
  self.table_name = "configuraciones_pc"

  belongs_to :persona

  has_many :configuracion_items,
           class_name: "ConfiguracionItem",
           foreign_key: "configuracion_pc_id",
           dependent: :destroy
  has_many :productos, through: :configuracion_items

  validates :nombre, :estado, presence: true
end
