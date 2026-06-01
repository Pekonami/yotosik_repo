class RequisitoJuego < ApplicationRecord
  self.table_name = "requisitos_juegos"

  belongs_to :juego

  validates :preset, :resolucion, :fps_objetivo, presence: true
end
