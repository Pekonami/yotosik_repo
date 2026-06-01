module Admin
  class ResenasProductoController < Admin::BaseController
    def index
      @resenas = ResenaProducto.order(created_at: :desc).page(params[:page])
    end

    def update
      @resena = ResenaProducto.find(params[:id])
      if @resena.update(aprobada: params[:resena_producto][:aprobada])
        redirect_to admin_resenas_producto_path, notice: "Reseña actualizada"
      else
        redirect_to admin_resenas_producto_path, alert: @resena.errors.full_messages.to_sentence
      end
    end

    def destroy
      @resena = ResenaProducto.find(params[:id])
      @resena.destroy
      redirect_to admin_resenas_producto_path, notice: "Reseña eliminada"
    end
  end
end
