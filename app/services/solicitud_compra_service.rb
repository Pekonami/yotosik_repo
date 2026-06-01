require "securerandom"

class SolicitudCompraService
  class Error < StandardError; end
  class CarritoVacioError < Error; end
  class StockInsuficienteError < Error; end
  class SolicitudDuplicadaError < Error; end

  VENTANA_DUPLICADOS = 10.minutes

  def initialize(persona:, metodo_entrega:, direccion: nil)
    @persona = persona
    @metodo_entrega = metodo_entrega.presence || "retiro"
    @direccion = direccion.presence || persona.direccion
  end

  def call
    CarritoCompra.transaction do
      carrito = CarritoCompra.lock.find_by!(persona: @persona, tipo: "carrito", estado: "activo")
      items = carrito.carrito_compra_items.includes(:producto).to_a
      raise CarritoVacioError, "El carrito esta vacio" if items.empty?

      validar_solicitud_duplicada!(items)
      validar_stock!(items)

      compras = crear_compras_desde_items(items)
      vaciar_carrito!(carrito)
      compras.one? ? compras.first : compras
    end
  end

  private

  def firma_items(items)
    items.sort_by(&:producto_id).map { |item| "#{item.producto_id}:#{item.cantidad}" }.join("|")
  end

  def validar_solicitud_duplicada!(items)
    firmas = firmas_por_vendedor(items)

    recientes = CarritoCompra.compras
                             .includes(:detalle_compras)
                             .where(persona: @persona)
                             .where("fecha >= ?", VENTANA_DUPLICADOS.ago)

    duplicada = firmas.all? do |firma|
      recientes.any? { |compra| compra.firma_items_desde_detalle == firma }
    end

    raise SolicitudDuplicadaError, "Ya existe una solicitud reciente con los mismos productos" if duplicada
  end

  def firmas_por_vendedor(items)
    items.group_by { |item| item.producto.vendedor_id }
         .values
         .map { |items_vendedor| firma_items(items_vendedor) }
  end

  def validar_stock!(items)
    productos = Producto.lock.where(id: items.map(&:producto_id)).index_by(&:id)

    faltantes = items.filter_map do |item|
      producto = productos[item.producto_id]
      next unless producto.nil? || producto.stock < item.cantidad

      nombre = producto&.nombre || "Producto ##{item.producto_id}"
      disponible = producto&.stock.to_i
      "#{nombre} (solicitado: #{item.cantidad}, disponible: #{disponible})"
    end

    return if faltantes.empty?

    raise StockInsuficienteError, "Stock insuficiente para: #{faltantes.join(', ')}"
  end

  def crear_compras_desde_items(items)
    items_por_vendedor = items.group_by { |item| item.producto.vendedor_id }
    costo_envio_restante = @metodo_entrega == "despacho" ? 5990 : 0

    items_por_vendedor.values.map.with_index do |items_vendedor, index|
      costo_envio_compra = index.zero? ? costo_envio_restante : 0
      crear_compra_desde_items(items_vendedor, costo_envio_compra)
    end
  end

  def crear_compra_desde_items(items, costo_envio)
    total_items = items.sum { |item| item.cantidad * item.precio_unitario.to_i }

    compra = CarritoCompra.create!(
      persona: @persona,
      tipo: "compra",
      estado: "pendiente",
      fecha: Time.current,
      metodo_entrega: @metodo_entrega,
      direccion: @direccion,
      costo_envio: costo_envio,
      total: total_items + costo_envio,
      numero_orden: generar_numero_orden
    )

    items.each do |item|
      producto = item.producto
      DetalleCompra.create!(
        carrito_compra: compra,
        producto: producto,
        cantidad: item.cantidad,
        precio_unitario: item.precio_unitario
      )
    end

    compra
  end

  def vaciar_carrito!(carrito)
    carrito.carrito_compra_items.destroy_all
    carrito.update!(total: 0, costo_envio: 0, metodo_entrega: "retiro")
  end

  def generar_numero_orden
    loop do
      candidato = "ORD-#{Time.current.strftime('%Y%m%d')}-#{SecureRandom.random_number(10_000).to_s.rjust(4, '0')}"
      return candidato unless CarritoCompra.exists?(numero_orden: candidato)
    end
  end
end
