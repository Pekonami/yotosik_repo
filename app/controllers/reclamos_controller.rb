class ReclamosController < ApplicationController
  before_action :authenticate_persona! # acmin
  before_action :set_reclamo, only: [ :show ]

  def index
    @reclamos = Reclamo.de_usuario(current_persona.id).recientes
  end

  def new
    @reclamo = Reclamo.new
  end

  def create
    @reclamo = Reclamo.new(reclamo_params)
    @reclamo.reclamante = current_persona
    if @reclamo.save
      current_persona.notificaciones.create!(tipo: "reclamo_creado", 
                                             data: { reclamo_id: @reclamo.id, titulo: @reclamo.titulo })
      redirect_to @reclamo, notice: t("reclamos.created")
    else
      render :new, status: :unprocessable_entity
    end
  end
  # separé la parte de admin en /admin/reclamos_controller !!!!!!!!!!!!!!!!
  def show
    authorize_view!
  end

  private

  def set_reclamo
    @reclamo = Reclamo.find(params[:id])
  end


  def reclamo_params
    params.require(:reclamo).permit(
      :titulo,
      :descripcion,
      :tipo,
      :categoria,
      :producto_id,
      :detalle_compra_id,
      :vendedor_id,
      evidencias_urls: []
    )
  end

  def authorize_view!
    return if @reclamo.reclamante_id == current_persona.id || current_persona.roles.exists?(nombre_rol: "administrador")
    redirect_to reclamos_path, alert: t("reclamos.forbidden")
  end
end
