module Admin
  class JuegosController < BaseController
    before_action :set_juego, only: [ :edit, :update, :destroy ]

    def index
      @juegos = Juego.order(created_at: :desc)
    end

    def new
      @juego = Juego.new
    end

    def create
      @juego = Juego.new(juego_params)

      if @juego.save
        redirect_to admin_juegos_path, notice: "Juego creado correctamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @juego.update(juego_params)
        redirect_to admin_juegos_path, notice: "Juego actualizado correctamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @juego.destroy!
      redirect_to admin_juegos_path, notice: "Juego eliminado correctamente."
    end

    private

    def set_juego
      @juego = Juego.find(params[:id])
    end

    def juego_params
      params.require(:juego).permit(:nombre, :genero, :steam_app_id)
    end
  end
end
