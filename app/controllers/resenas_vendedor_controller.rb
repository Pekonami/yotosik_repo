class ResenasVendedorController < ApplicationController
  before_action :authenticate_persona!
  before_action :set_conversacion

  def create
    unless @conversacion.comprador_id == current_persona.id
      redirect_to conversacion_path(@conversacion), alert: "No puedes calificar en esta conversación." and return
    end

    if ResenaVendedor.exists?(conversacion: @conversacion, comprador: current_persona)
      redirect_to conversacion_path(@conversacion), alert: "Ya has calificado a este vendedor." and return
    end

    @resena = ResenaVendedor.new(resena_params)
    @resena.conversacion = @conversacion
    @resena.comprador = current_persona
    @resena.vendedor = @conversacion.vendedor

    if @resena.save
      redirect_to conversacion_path(@conversacion), notice: "Gracias por tu calificación."
    else
      redirect_to conversacion_path(@conversacion), alert: @resena.errors.full_messages.to_sentence
    end
  end

  def destroy
    @resena = ResenaVendedor.find(params[:id])
    if @resena.comprador == current_persona || current_persona.administrador?
      @resena.destroy
      redirect_to conversacion_path(@conversacion), notice: "Reseña eliminada."
    else
      redirect_to conversacion_path(@conversacion), alert: "No tienes permisos."
    end
  end

  private

  def set_conversacion
    @conversacion = Conversacion.find(params[:conversacion_id])
  end

  def resena_params
    params.require(:resena_vendedor).permit(:calificacion, :titulo, :comentario)
  end
end
