class PerfilesController < ApplicationController
  def show
    @persona = Persona.find_by!(username: params[:username])
    @puede_ver_inactivos = persona_signed_in? && (current_persona == @persona || current_persona.administrador?)

    @productos_publicados = @persona.productos.order(created_at: :desc).limit(12)
    @productos_publicados = @productos_publicados.where(estado_publicacion: "activo") unless @puede_ver_inactivos
  end

  def calificaciones
    @persona = Persona.find_by!(username: params[:username])

    if persona_signed_in?
      @conversacion_para_calificar = Conversacion
                                     .where(comprador_id: current_persona.id, vendedor_id: @persona.id)
                                     .order(updated_at: :desc)
                                     .first
    end
  end
end
