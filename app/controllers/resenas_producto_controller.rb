class ResenasProductoController < ApplicationController
  before_action :authenticate_persona!, only: [ :create, :destroy ]
  before_action :set_producto

  def create
    @resena = @producto.resenas_producto.new(resena_params)
    @resena.comprador = current_persona

    if @resena.save
      redirect_to producto_path(@producto), notice: "Reseña creada."
    else
      redirect_to producto_path(@producto), alert: @resena.errors.full_messages.to_sentence
    end
  end

  def destroy
    @resena = @producto.resenas_producto.find(params[:id])

    if @resena.comprador == current_persona || current_persona.administrador?
      @resena.destroy
      redirect_to producto_path(@producto), notice: "Reseña eliminada."
    else
      redirect_to producto_path(@producto), alert: "No autorizado para eliminar esta reseña"
    end
  end

  private

  def set_producto
    @producto = Producto.find(params[:producto_id])
  end

  def resena_params
    datos = params[:resena_producto] || params
    datos.permit(:calificacion, :titulo, :comentario)
  end
end
