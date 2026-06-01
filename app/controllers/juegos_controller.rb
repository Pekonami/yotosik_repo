class JuegosController < ApplicationController
  before_action :authenticate_persona!, only: [ :sync_steam_library ]

  def index
    @termino_busqueda = params[:q].to_s.strip
    @genero_actual = params[:genero].presence
    @steam_app_id = parse_integer(params[:steam_app_id])
    @fecha_desde = parse_date(params[:fecha_desde])
    @fecha_hasta = parse_date(params[:fecha_hasta])
    @generos = Juego.distinct.order(:genero).pluck(:genero).compact
    @steam_juegos = steam_juegos_conectados

    @filtro_activo = [ @termino_busqueda.presence, @genero_actual, @steam_app_id, @fecha_desde, @fecha_hasta ].any?

    @juegos = Juego.order(:nombre)

    @juegos = @juegos.where(genero: @genero_actual) if @genero_actual.present?
    @juegos = @juegos.where(steam_app_id: @steam_app_id) if @steam_app_id

    if @termino_busqueda.present?
      patron = "%#{@termino_busqueda}%"
      @juegos = @juegos.where("nombre ILIKE :q OR genero ILIKE :q", q: patron)
    end

    if @fecha_desde
      @juegos = @juegos.where("created_at >= ?", @fecha_desde.beginning_of_day)
    end

    if @fecha_hasta
      @juegos = @juegos.where("created_at <= ?", @fecha_hasta.end_of_day)
    end
  end

  def show
    @juego = Juego.find(params[:id])
    @requisitos = @juego.requisitos_juegos.order(:preset, :resolucion, :fps_objetivo)
    @recomendaciones = @juego.recomendaciones.includes(:persona, recomendacion_items: :producto)
                             .order(updated_at: :desc)
    @importaciones = @juego.importaciones_steam.order(updated_at: :desc)
    @steam_importacion = @juego.ultima_importacion_steam
    @steam_requisitos = @steam_importacion&.steam_requirements || {}
  end

  def sync_steam_library
    steam_account_id = params[:steam_account_id].presence || current_persona.steam_account_id

    if steam_account_id.blank?
      redirect_to juegos_path, alert: "Debes ingresar tu Steam ID de 64 bits para sincronizar la biblioteca."
      return
    end

    unless current_persona.update(steam_account_id: steam_account_id)
      redirect_to juegos_path, alert: current_persona.errors.full_messages.to_sentence
      return
    end

    result = Steam::LibrarySyncService.new(persona: current_persona, steam_account_id: steam_account_id).call

    if result.success
      redirect_to juegos_path, notice: result.message
    else
      redirect_to juegos_path, alert: result.message
    end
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

  def steam_juegos_conectados
    return [] unless persona_signed_in? && current_persona.steam_account_id.present?

    current_persona.importaciones_steam
                   .includes(:juego)
                   .where.not(raw_payload: [ nil, "" ])
                   .order(updated_at: :desc)
                   .to_a
                   .uniq { |importacion| importacion.juego_id }
                   .map(&:juego)
  end
end
