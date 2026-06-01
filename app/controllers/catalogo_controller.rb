class CatalogoController < ApplicationController
  def index
    @total_productos = administrador_actual? ? Producto.count : Producto.where(estado_publicacion: "activo").count
    @total_juegos = Juego.count
    categorias_base = Producto.distinct.order(:categoria)
    categorias_base = categorias_base.where(estado_publicacion: "activo") unless administrador_actual?
    @categorias = categorias_base.pluck(:categoria)
    @termino_busqueda = params[:q].to_s.strip
    @precio_min = parse_integer(params[:precio_min])
    @precio_max = parse_integer(params[:precio_max])
    @fecha_desde = parse_date(params[:fecha_desde])
    @fecha_hasta = parse_date(params[:fecha_hasta])
    @filtro_activo = [ @termino_busqueda.presence, @precio_min, @precio_max, @fecha_desde, @fecha_hasta ].any?

    @reco_presupuesto = parse_integer(params[:reco_presupuesto])
    @reco_cpu = params[:reco_cpu].to_s.strip
    @reco_gpu = params[:reco_gpu].to_s.strip
    @reco_ram_gb = parse_integer(params[:reco_ram_gb])
    @reco_storage_gb = parse_integer(params[:reco_storage_gb])
    @reco_preset = params[:reco_preset].presence
    @reco_resolucion = params[:reco_resolucion].presence
    @reco_fps = parse_integer(params[:reco_fps])
    @reco_componentes_activo = [
      @reco_cpu.presence,
      @reco_gpu.presence,
      @reco_ram_gb,
      @reco_storage_gb,
      @reco_preset,
      @reco_resolucion,
      @reco_fps
    ].any?
    @reco_activo = @reco_presupuesto.present?
    @reco_falta_presupuesto = @reco_componentes_activo && @reco_presupuesto.blank?

    @reco_presets = RequisitoJuego.distinct.order(:preset).pluck(:preset)
    @reco_resoluciones = RequisitoJuego.distinct.order(:resolucion).pluck(:resolucion)
    @reco_resultados = []
    @reco_sin_costos = []
    @steam_importaciones = steam_importaciones_usuario
    @steam_juegos = @steam_importaciones.map(&:juego).uniq { |juego| juego.id }

    productos = Producto.includes(:vendedor).order(created_at: :desc)
    productos = productos.where(estado_publicacion: "activo") unless administrador_actual?
    juegos = Juego.order(created_at: :desc)

    if @termino_busqueda.present?
      patron = "%#{@termino_busqueda}%"
      productos = productos.where(
        "nombre ILIKE :q OR marca ILIKE :q OR descripcion ILIKE :q",
        q: patron
      )
      juegos = juegos.where(
        "nombre ILIKE :q OR genero ILIKE :q OR CAST(steam_app_id AS TEXT) ILIKE :q",
        q: patron
      )
    end

    productos = productos.where("precio >= ?", @precio_min) if @precio_min
    productos = productos.where("precio <= ?", @precio_max) if @precio_max

    if @fecha_desde
      productos = productos.where("created_at >= ?", @fecha_desde.beginning_of_day)
      juegos = juegos.where("created_at >= ?", @fecha_desde.beginning_of_day)
    end

    if @fecha_hasta
      productos = productos.where("created_at <= ?", @fecha_hasta.end_of_day)
      juegos = juegos.where("created_at <= ?", @fecha_hasta.end_of_day)
    end

    limite = @filtro_activo ? nil : 8
    @productos_recientes = limite ? productos.limit(limite) : productos
    @juegos_recientes = limite ? juegos.limit(limite) : juegos

    return unless @reco_activo

    requisitos = RequisitoJuego.includes(:juego).order(:juego_id)
    requisitos = requisitos.where("ram_gb <= ?", @reco_ram_gb) if @reco_ram_gb
    requisitos = requisitos.where("storage_gb <= ?", @reco_storage_gb) if @reco_storage_gb
    requisitos = requisitos.where("fps_objetivo <= ?", @reco_fps) if @reco_fps
    requisitos = requisitos.where(preset: @reco_preset) if @reco_preset.present?
    requisitos = requisitos.where(resolucion: @reco_resolucion) if @reco_resolucion.present?
    requisitos = requisitos.where("cpu_referencia ILIKE ?", "%#{@reco_cpu}%") if @reco_cpu.present?
    requisitos = requisitos.where("gpu_referencia ILIKE ?", "%#{@reco_gpu}%") if @reco_gpu.present?

    requisitos_by_key = requisitos.index_by do |req|
      [ req.juego_id, req.preset, req.resolucion, req.fps_objetivo ]
    end
    return if requisitos_by_key.empty?

    juegos_con_requisitos = requisitos_by_key.keys.map(&:first).uniq
    recomendaciones = Recomendacion.includes(:juego).where(juego_id: juegos_con_requisitos)
    costos_por_reco = Recomendacion
                      .joins(recomendacion_items: :producto)
                      .where(id: recomendaciones.select(:id))
                      .group("recomendaciones.id")
                      .sum("productos.precio")

    mejor_por_juego = {}
    juegos_con_costos = []

    recomendaciones.each do |reco|
      requisito = requisitos_by_key[[ reco.juego_id, reco.preset, reco.resolucion, reco.fps_objetivo ]]
      next unless requisito

      costo = costos_por_reco[reco.id]
      if costo
        juegos_con_costos << reco.juego_id
      else
        next
      end

      next if costo > @reco_presupuesto

      actual = mejor_por_juego[reco.juego_id]
      next unless actual.nil? ||
         reco.fps_objetivo > actual[:recomendacion].fps_objetivo ||
         (reco.fps_objetivo == actual[:recomendacion].fps_objetivo && costo < actual[:costo])
      mejor_por_juego[reco.juego_id] = {
        recomendacion: reco,
        requisito: requisito,
        costo: costo
      }
    end

    @reco_resultados = mejor_por_juego.values.map do |entry|
      {
        juego: entry[:recomendacion].juego,
        requisito: entry[:requisito],
        costo_min: entry[:costo]
      }
    end

    @reco_sin_costos = juegos_con_requisitos - juegos_con_costos.uniq
  end

  private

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

  def administrador_actual?
    persona_signed_in? && current_persona.administrador?
  end

  def steam_importaciones_usuario
    return [] unless persona_signed_in? && current_persona.steam_account_id.present?

    current_persona.importaciones_steam.includes(:juego).order(updated_at: :desc).to_a
  end
end
