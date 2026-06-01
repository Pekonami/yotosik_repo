class ConfiguracionItem < ApplicationRecord
  belongs_to :configuracion_pc,
             class_name: "ConfiguracionPc",
             foreign_key: "configuracion_pc_id"
  belongs_to :producto

  validates :cantidad, presence: true, numericality: { greater_than: 0 }
  validates :rol_componente, presence: true
end
