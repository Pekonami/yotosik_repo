class CategoriasController < ApplicationController
  def index
    base = Producto.group(:categoria).order(:categoria)
    base = base.where(estado_publicacion: "activo") unless administrador_actual?
    @categorias = base.count
  end

  def show
    @categoria = params[:id]
    @productos = Producto.includes(:vendedor)
                         .where(categoria: @categoria)
                         .order(created_at: :desc)
    @productos = @productos.where(estado_publicacion: "activo") unless administrador_actual?
  end

  private

  def administrador_actual?
    persona_signed_in? && current_persona.administrador?
  end
end
