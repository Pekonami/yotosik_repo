class RecomendacionItem < ApplicationRecord
  belongs_to :recomendacion
  belongs_to :producto

  validates :tipo, presence: true
end
