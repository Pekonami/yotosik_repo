class ConversacionesController < ApplicationController
  before_action :authenticate_persona!
  before_action :set_conversacion, only: [ :show ]
  before_action :require_participante!, only: [ :show ]

  def index
    @conversaciones = Conversacion
                      .includes(:producto, :comprador, :vendedor, mensajes: :emisor)
                      .where("comprador_id = :id OR vendedor_id = :id", id: current_persona.id)
                      .order(updated_at: :desc)
  end

  def show
    @mensajes = @conversacion.mensajes.includes(:emisor).order(:created_at)
    @mensaje = Mensaje.new
  end

  def create
    producto = Producto.find(params[:producto_id])

    if producto.vendedor_id == current_persona.id
      redirect_to producto_path(producto), alert: "No puedes iniciar una conversacion contigo mismo."
      return
    end

    conversacion = Conversacion.find_or_create_by!(comprador: current_persona,
                                                   vendedor: producto.vendedor,
                                                   producto: producto)

    redirect_to conversacion_path(conversacion)
  end

  def create_desde_venta
    detalle = DetalleCompra.includes(:producto, carrito_compra: :persona).find(params[:detalle_compra_id])

    unless detalle.producto.vendedor_id == current_persona.id
      redirect_to menu_vendedor_path, alert: "No tienes permisos para esta venta."
      return
    end

    conversacion = Conversacion.find_or_create_by!(
      comprador: detalle.carrito_compra.persona,
      vendedor: current_persona,
      producto: detalle.producto,
      carrito_compra: detalle.carrito_compra
    )

    redirect_to conversacion_path(conversacion)
  end

  private

  def set_conversacion
    @conversacion = Conversacion.includes(:producto, :comprador, :vendedor).find(params[:id])
  end

  def require_participante!
    return if @conversacion.comprador_id == current_persona.id || @conversacion.vendedor_id == current_persona.id

    redirect_to conversaciones_path, alert: "No tienes acceso a esta conversacion." and return
  end
end
