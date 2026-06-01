require "test_helper"

class ProductoTest < ActiveSupport::TestCase
  setup do
    @persona = personas(:one)
  end

  test "producto valido con todos los atributos" do
    producto = Producto.new(
      nombre: "XPS 13",
      precio: 1200000,
      stock: 5,
      vendedor: @persona,
      marca: "Dell",
      categoria: "Laptops",
      rank: 9
    )
    assert producto.valid?
  end

  test "producto invalido sin nombre" do
    producto = Producto.new(
      precio: 1200000,
      stock: 5,
      vendedor: @persona,
      marca: "Dell",
      categoria: "Laptops"
    )
    assert_not producto.valid?
  end

  test "producto invalido sin vendedor" do
    producto = Producto.new(
      nombre: "XPS 13",
      precio: 1200000,
      stock: 5,
      marca: "Dell",
      categoria: "Laptops"
    )
    assert_not producto.valid?
  end
end
