class CarritosController < ApplicationController
  before_action :authenticate_persona!

  def show
    @carrito = carrito_activo
    @items = @carrito.carrito_compra_items.includes(:producto).order(created_at: :desc)
    @subtotal = @items.sum { |item| item.cantidad * item.precio_unitario.to_i }
  end

  def solicitar_compra
    resultado = SolicitudCompraService.new(
      persona: current_persona,
      metodo_entrega: params[:metodo_entrega],
      direccion: params[:direccion]
    ).call

    compras = Array(resultado)

    notice = if compras.one?
               "Solicitud de compra creada: #{compras.first.numero_orden}"
    else
      "Solicitudes de compra creadas: #{compras.map(&:numero_orden).join(', ')}"
    end

    redirect_to carrito_path, notice: notice
  rescue SolicitudCompraService::Error => e
    redirect_to carrito_path, alert: e.message
  end

  private

  def carrito_activo
    CarritoCompra.activo_para(current_persona)
  end
end
