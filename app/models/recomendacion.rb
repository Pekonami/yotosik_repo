class Recomendacion < ApplicationRecord
  self.table_name = "recomendaciones"

  belongs_to :persona, optional: true
  belongs_to :juego

  has_many :recomendacion_items, dependent: :destroy

  validates :preset, :resolucion, :fps_objetivo, presence: true
end
