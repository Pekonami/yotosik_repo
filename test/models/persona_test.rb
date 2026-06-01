require "test_helper"

class PersonaTest < ActiveSupport::TestCase
  test "crea persona valida" do
    persona = Persona.new(
      nombres: "Cindy",
      apellidos: "Nero",
      username: "cindynero123",
      correo_electronico: "cindynero@mail.com",
      password: "12345678"
    )

    assert persona.save
  end

  test "falla sin password" do
    persona = Persona.new(
      nombres: "Cindy",
      username: "cindynero123"
    )

    assert_not persona.save
  end

  test "crea o reutiliza persona desde steam auth" do
    auth = Struct.new(:uid, :info).new(
      "76561198012345678",
      Struct.new(:nickname, :name).new("SteamUser", "Steam User")
    )

    persona = Persona.from_steam_auth(auth)

    assert persona.persisted?
    assert_equal "76561198012345678", persona.steam_account_id
    assert_equal "SteamUser", persona.nombres
    assert_equal "steam_76561198012345678", persona.username
    assert_equal "steam_76561198012345678@steam.local", persona.correo_electronico
  end

  test "eliminar persona elimina todo lo asociado" do
    persona = personas(:one)

    persona.destroy

    assert_equal 0, Producto.where(vendedor_id: persona.id).count
    assert_equal 0, CarritoCompra.where(persona_id: persona.id).count
    assert_equal 0, PersonaRole.where(persona_id: persona.id).count
  end
end
