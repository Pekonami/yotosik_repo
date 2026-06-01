class ResenaPlataforma < ApplicationRecord
  self.table_name = "resenas_plataforma"

  belongs_to :persona

  validates :calificacion, presence: true, inclusion: { in: 1..5 }
end
