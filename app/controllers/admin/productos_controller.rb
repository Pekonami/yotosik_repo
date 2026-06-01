module Admin
  class ProductosController < BaseController
    before_action :set_producto, only: [ :edit, :update, :destroy ]
    before_action :set_vendedores, only: [ :new, :create ]

    def index
      @productos = Producto.includes(:vendedor).order(created_at: :desc)
    end

    def new
      @producto = Producto.new(condicion: "nuevo", estado_publicacion: "activo", stock: 0)
    end

    def create
      @producto = Producto.new(producto_params)

      if @producto.save
        redirect_to admin_productos_path, notice: "Producto creado correctamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @producto.update(producto_params)
        redirect_to admin_productos_path, notice: "Producto actualizado correctamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @producto.destroy!
      redirect_to admin_productos_path, notice: "Producto eliminado correctamente."
    end

    private

    def set_producto
      @producto = Producto.find(params[:id])
    end

    def set_vendedores
      @vendedores = Persona.order(:username)
    end

    def producto_params
      params.require(:producto).permit(
        :nombre,
        :descripcion,
        :categoria,
        :marca,
        :precio,
        :stock,
        :condicion,
        :estado_publicacion,
        :vendedor_id
      )
    end
  end
end
