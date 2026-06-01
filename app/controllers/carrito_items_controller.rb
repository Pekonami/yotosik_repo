class CarritoItemsController < ApplicationController
  before_action :authenticate_persona!
  before_action :set_carrito

  def create
    producto = Producto.find(params[:producto_id])
    cantidad_agregada = [ params[:cantidad].to_i, 1 ].max

    if producto.estado_publicacion != "activo"
      redirect_back fallback_location: carrito_path, alert: "Producto no disponible para compra"
      return
    end

    if producto.stock.to_i <= 0
      redirect_back fallback_location: carrito_path, alert: "No hay stock de este producto"
      return
    end

    item = @carrito.carrito_compra_items.find_or_initialize_by(producto: producto)
    nueva_cantidad = item.new_record? ? cantidad_agregada : item.cantidad + cantidad_agregada

    if nueva_cantidad > producto.stock
      redirect_back fallback_location: carrito_path,
                    alert: "Stock insuficiente para #{producto.nombre}. Disponible: #{producto.stock}"
      return
    end

    item.assign_attributes(cantidad: nueva_cantidad, precio_unitario: producto.precio)
    item.save!

    @carrito.recalcular_total!
    redirect_back fallback_location: carrito_path, notice: "Producto agregado al carrito"
  end

  def update
    item = @carrito.carrito_compra_items.find(params[:id])
    nueva_cantidad = [ params[:cantidad].to_i, 1 ].max

    if item.producto.estado_publicacion != "activo"
      redirect_to carrito_path, alert: "Producto no disponible para compra"
      return
    end

    if nueva_cantidad > item.producto.stock
      redirect_to carrito_path,
                  alert: "Stock insuficiente para #{item.producto.nombre}. Disponible: #{item.producto.stock}"
      return
    end

    item.update!(cantidad: nueva_cantidad)
    @carrito.recalcular_total!

    redirect_to carrito_path, notice: "Cantidad actualizada"
  end

  def destroy
    item = @carrito.carrito_compra_items.find(params[:id])
    item.destroy!
    @carrito.recalcular_total!

    redirect_to carrito_path, notice: "Producto eliminado del carrito"
  end

  private

  def set_carrito
    @carrito = CarritoCompra.activo_para(current_persona)
  end
end
