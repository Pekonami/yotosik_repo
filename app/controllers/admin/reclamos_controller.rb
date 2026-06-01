module Admin
  class ReclamosController < BaseController
    before_action :set_reclamo, only: [ :show, :update ]

    def index
      @reclamos = Reclamo.recientes
    end

    def show
    end

    def update
      if @reclamo.update(admin_reclamo_params.merge(administrador_id: current_persona.id))
        redirect_to admin_reclamo_path(@reclamo), notice: t("reclamos.updated")
      else
        render :show, status: :unprocessable_entity
      end
    end

    private

    def set_reclamo
      @reclamo = Reclamo.find(params[:id])
    end

    def admin_reclamo_params
      params.require(:reclamo).permit(
        :estado,
        :prioridad,
        :resolucion,
        :resultado_investigacion,
        :notas_internas
      )
    end
  end
end
