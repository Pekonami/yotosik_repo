module Admin
  class PersonasController < BaseController # admin edita permisos y estado de vendedor o admin
    before_action :set_persona, only: [ :edit, :update ]

    def index
      @personas = Persona.includes(:roles).order(created_at: :desc)
    end

    def edit
      @roles = roles_editables
    end

    def update
      if @persona.update(persona_params)
        asegurar_rol_cliente!
        redirect_to admin_personas_path, notice: "Usuario actualizado correctamente."
      else
        @roles = roles_editables
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_persona
      @persona = Persona.find(params[:id])
    end

    def roles_editables
      Role.where.not(nombre_rol: "cliente").order(:nombre_rol)
    end

    def asegurar_rol_cliente!
      rol_cliente = Role.find_by(nombre_rol: "cliente")
      return unless rol_cliente
      return if @persona.role_ids.include?(rol_cliente.id)

      @persona.roles << rol_cliente
    end


    def persona_params
      permitted = params.require(:persona).permit(:estado_vendedor, role_ids: [])
      permitted[:role_ids] = Array(permitted[:role_ids]).reject(&:blank?)
      permitted
    end
  end
end
