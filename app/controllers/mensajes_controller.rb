class MensajesController < ApplicationController
  before_action :authenticate_persona!
  before_action :set_conversacion

  def create
    @mensaje = @conversacion.mensajes.new(mensaje_params)
    @mensaje.emisor = current_persona

    if @mensaje.save
      redirect_to conversacion_path(@conversacion)
    else
      @mensajes = @conversacion.mensajes.includes(:emisor).order(:created_at)
      render "conversaciones/show", status: :unprocessable_entity
    end
  end

  private

  def set_conversacion
    @conversacion = Conversacion.includes(:producto, :comprador, :vendedor).find(params[:conversacion_id])
    return if @conversacion.comprador_id == current_persona.id || @conversacion.vendedor_id == current_persona.id

    redirect_to conversaciones_path, alert: "No tienes acceso a esta conversacion." and return
  end

  def mensaje_params
    params.require(:mensaje).permit(:contenido)
  end
end
