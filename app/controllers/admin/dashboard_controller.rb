module Admin
  class DashboardController < BaseController
    def index
      @stats = {
        reclamos_pendientes: Reclamo.where(estado: "pendiente").count,
        productos_activos: Producto.where(estado_publicacion: "activo").count,
        usuarios_totales: Persona.count,
        juegos_totales: Juego.count
      }
    end
  end
end
