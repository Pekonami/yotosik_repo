class Role < ApplicationRecord
  has_many :persona_roles
  has_many :personas, through: :persona_roles

  validates :nombre_rol, presence: true
end
