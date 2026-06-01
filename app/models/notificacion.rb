class Notificacion < ApplicationRecord
  self.table_name = "notificaciones"

  belongs_to :persona

  validates :tipo, presence: true
end
