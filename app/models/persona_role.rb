class PersonaRole < ApplicationRecord
  belongs_to :persona
  belongs_to :role

  after_create :asegurar_cliente
  def asegurar_cliente
    if role.nombre_rol == "administrador" || role.nombre_rol == "vendedor"
      cliente = Role.find_by(nombre_rol: "cliente")

      unless persona.roles.include?(cliente)
        persona.roles << cliente
      end
    end
  end
end
