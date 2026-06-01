require "test_helper"

class PersonaRoleTest < ActiveSupport::TestCase
  test "administrador tambien es cliente" do
    persona = personas(:one)

    rol_admin = roles(:administrador)

    PersonaRole.create!(persona: persona, role: rol_admin)

    assert persona.roles.exists?(nombre_rol: "cliente")
  end

  test "vendedor tambien es cliente" do
    persona = personas(:two)

    rol_vendedor = roles(:vendedor)

    PersonaRole.create!(persona: persona, role: rol_vendedor)

    assert persona.roles.exists?(nombre_rol: "cliente")
  end

  test "no duplica rol cliente" do
    persona = personas(:one)
    rol_admin = roles(:administrador)

    PersonaRole.create!(persona: persona, role: rol_admin)
    PersonaRole.create!(persona: persona, role: rol_admin)

    clientes = persona.roles.where(nombre_rol: "cliente")

    assert_equal 1, clientes.count
  end

end
