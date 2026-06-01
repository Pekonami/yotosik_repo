class ProductosController < ApplicationController
  before_action :authenticate_persona!, only: [ :edit, :update, :destroy ]
  before_action :set_producto, only: [ :show, :edit, :update, :destroy ]
  before_action :require_dueno_o_admin!, only: [ :edit, :update, :destroy ]
  before_action :ensure_producto_visible!, only: [ :show ]

  def index
    @categorias = Producto.distinct.order(:categoria).pluck(:categoria)
    @categoria_actual = params[:categoria].presence
    @termino_busqueda = params[:q].to_s.strip
    @estado_actual = params[:estado_publicacion].presence
    @condicion_actual = params[:condicion].presence
    @precio_min = parse_integer(params[:precio_min])
    @precio_max = parse_integer(params[:precio_max])
    @stock_min = parse_integer(params[:stock_min])
    @stock_max = parse_integer(params[:stock_max])
    @fecha_desde = parse_date(params[:fecha_desde])
    @fecha_hasta = parse_date(params[:fecha_hasta])
    @estados_publicacion = Producto.distinct.order(:estado_publicacion).pluck(:estado_publicacion)
    @condiciones = Producto.distinct.order(:condicion).pluck(:condicion)

    @filtro_activo = [
      @termino_busqueda.presence,
      @categoria_actual,
      @estado_actual,
      @condicion_actual,
      @precio_min,
      @precio_max,
      @stock_min,
      @stock_max,
      @fecha_desde,
      @fecha_hasta
    ].any?

    @productos = Producto.includes(:vendedor).order(created_at: :desc)
    @productos = @productos.where(estado_publicacion: "activo") unless administrador_actual?
    @productos = @productos.where(categoria: @categoria_actual) if @categoria_actual.present?
    @productos = @productos.where(estado_publicacion: @estado_actual) if @estado_actual.present?
    @productos = @productos.where(condicion: @condicion_actual) if @condicion_actual.present?

    if @termino_busqueda.present?
      patron = "%#{@termino_busqueda}%"
      @productos = @productos.where(
        "nombre ILIKE :q OR marca ILIKE :q OR descripcion ILIKE :q",
        q: patron
      )
    end

    @productos = @productos.where("precio >= ?", @precio_min) if @precio_min
    @productos = @productos.where("precio <= ?", @precio_max) if @precio_max
    @productos = @productos.where("stock >= ?", @stock_min) if @stock_min
    @productos = @productos.where("stock <= ?", @stock_max) if @stock_max

    if @fecha_desde
      @productos = @productos.where("created_at >= ?", @fecha_desde.beginning_of_day)
    end

    if @fecha_hasta
      @productos = @productos.where("created_at <= ?", @fecha_hasta.end_of_day)
    end
  end

  def edit
    cargar_opciones_formulario
  end

  def update
    if @producto.update(producto_params)
      if params[:from_menu_vendedor].present?
        redirect_to menu_vendedor_path, notice: "Producto actualizado correctamente."
      else
        redirect_to producto_path(@producto), notice: "Producto actualizado correctamente."
      end
    else
      cargar_opciones_formulario
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @producto.destroy!
    redirect_back fallback_location: menu_vendedor_path, notice: "Producto eliminado correctamente."
  end

  def show
    @relacionados = Producto.where(categoria: @producto.categoria)
                            .where.not(id: @producto.id)
                            .order(rank: :desc, created_at: :desc)
                            .limit(6)
    @recomendaciones = Recomendacion.joins(:recomendacion_items)
                                    .where(recomendacion_items: { producto_id: @producto.id })
                                    .includes(:juego)
                                    .order(updated_at: :desc)
                                    .distinct
                                    .limit(10)
  end

  private

  def set_producto
    @producto = Producto.includes(:vendedor).find(params[:id])
  end

  def ensure_producto_visible!
    return if @producto.estado_publicacion != "inactivo"
    return if persona_signed_in? && (administrador_actual? || @producto.vendedor_id == current_persona.id)

    redirect_to productos_path, alert: "Producto no disponible."
  end

  def require_dueno_o_admin!
    return if administrador_actual? || @producto.vendedor_id == current_persona.id

    redirect_to productos_path, alert: "No tienes permisos para modificar este producto."
  end

  def cargar_opciones_formulario
    @categorias_disponibles = Producto.distinct.order(:categoria).pluck(:categoria)
    @condiciones = Producto.distinct.order(:condicion).pluck(:condicion)
    @estados_publicacion = Producto.distinct.order(:estado_publicacion).pluck(:estado_publicacion)
    @estados_publicacion |= [ "activo", "inactivo" ]

    @categorias_disponibles |= [ @producto.categoria ] if @producto&.categoria.present?
    @condiciones |= [ @producto.condicion ] if @producto&.condicion.present?
  end

  def producto_params
    params.require(:producto).permit(
      :nombre,
      :descripcion,
      :categoria,
      :marca,
      :precio,
      :stock,
      :condicion,
      :estado_publicacion,
      :imagen
    )
  end

  def administrador_actual?
    persona_signed_in? && current_persona.administrador?
  end

  def parse_integer(value)
    return if value.blank?

    Integer(value, 10)
  rescue ArgumentError
    nil
  end

  def parse_date(value)
    return if value.blank?

    Date.parse(value)
  rescue ArgumentError
    nil
  end
end
