class Juego < ApplicationRecord
  has_many :requisitos_juegos, class_name: "RequisitoJuego", dependent: :destroy
  has_many :importaciones_steam, class_name: "ImportacionSteam", dependent: :destroy
  has_many :recomendaciones, class_name: "Recomendacion", dependent: :destroy

  validates :nombre, presence: true

  def ultima_importacion_steam
    importaciones_steam.where.not(raw_payload: [ nil, "" ]).order(updated_at: :desc).first
  end
end
