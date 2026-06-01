class PerfilPublicoController < ApplicationController
  before_action :authenticate_persona!

  def edit
    @persona = current_persona
  end

  def update
    @persona = current_persona

    if @persona.update(perfil_publico_params)
      redirect_to perfil_publico_path(@persona.username), notice: "Perfil público actualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def perfil_publico_params
    params.require(:persona).permit(:biografia, :ciudad, :sitio_web, :imagen_perfil)
  end
end
