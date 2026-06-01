class SolicitudesController < ApplicationController
  before_action :authenticate_persona!

  def index
    @solicitudes = current_persona.carrito_compras
                                  .compras
                                  .includes(detalle_compras: :producto)
                                  .order("fecha DESC NULLS LAST, created_at DESC")
  end
end
