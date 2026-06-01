class MenuVendedorController < ApplicationController
  before_action :authenticate_persona!
  before_action :set_solicitud_compra, only: [ :aceptar_solicitud, :rechazar_solicitud ]

  def show
    cargar_panel_vendedor
    @nuevo_producto = current_persona.productos.build(condicion: "nuevo", estado_publicacion: "activo")
  end

  def crear_producto
    @nuevo_producto = current_persona.productos.new(producto_params)
    @nuevo_producto.condicion = "nuevo" if @nuevo_producto.condicion.blank?
    @nuevo_producto.estado_publicacion = "activo" if @nuevo_producto.estado_publicacion.blank?

    if @nuevo_producto.save
      redirect_to menu_vendedor_path, notice: "Producto creado correctamente."
    else
      cargar_panel_vendedor
      render :show, status: :unprocessable_entity
    end
  end

  def aceptar_solicitud
    faltantes = nil

    CarritoCompra.transaction do
      @solicitud_compra.lock!

      detalles = @solicitud_compra.detalle_compras.includes(:producto)
      productos = Producto.lock.where(id: detalles.map(&:producto_id)).index_by(&:id)

      faltantes = detalles.filter_map do |detalle|
        producto = productos[detalle.producto_id]
        next unless producto.nil? || producto.stock < detalle.cantidad

        nombre = producto&.nombre || "Producto ##{detalle.producto_id}"
        disponible = producto&.stock.to_i
        "#{nombre} (solicitado: #{detalle.cantidad}, disponible: #{disponible})"
      end

      raise ActiveRecord::Rollback if faltantes.any?

      detalles.each do |detalle|
        producto = productos[detalle.producto_id]
        producto.update!(stock: producto.stock - detalle.cantidad)
      end

      @solicitud_compra.update!(estado: "aceptada")
    end

    if faltantes.present?
      redirect_to menu_vendedor_path, alert: "Stock insuficiente para aceptar: #{faltantes.join(', ')}"
    else
      redirect_to menu_vendedor_path, notice: "Solicitud aceptada correctamente."
    end
  end

  def rechazar_solicitud
    @solicitud_compra.update!(estado: "rechazada")
    redirect_to menu_vendedor_path, notice: "Solicitud rechazada correctamente."
  end

  def actualizar_stock
    producto = current_persona.productos.find(params[:id])
    cantidad = params[:cantidad].to_i

    if cantidad <= 0
      redirect_to menu_vendedor_path, alert: "La cantidad a agregar debe ser mayor a 0."
      return
    end

    Producto.transaction do
      producto.lock!
      producto.update!(stock: producto.stock.to_i + cantidad)
    end

    redirect_to menu_vendedor_path, notice: "Stock actualizado correctamente."
  end

  private

  def set_solicitud_compra
    @solicitud_compra = CarritoCompra.compras
                                     .includes(detalle_compras: :producto)
                                     .find(params[:id])

    tiene_productos_del_vendedor = @solicitud_compra.detalle_compras.any? do |detalle|
      detalle.producto.vendedor_id == current_persona.id
    end

    raise ActiveRecord::RecordNotFound unless tiene_productos_del_vendedor

    return if @solicitud_compra.estado == "pendiente"

    redirect_to menu_vendedor_path, alert: "La solicitud ya no esta pendiente."
  end

  def cargar_panel_vendedor
    @productos_en_venta = current_persona.productos.order(created_at: :desc)
    @estados_publicacion = Producto.distinct.order(:estado_publicacion).pluck(:estado_publicacion)
    @estados_publicacion |= [ "activo", "inactivo" ]
    cargar_catalogo_modelos

    detalles_compra_vendedor = current_persona.detalle_compras_como_vendedor
                                              .joins(:carrito_compra)
                                              .where(carrito_compra: { tipo: "compra" })
                                              .includes(:producto, carrito_compra: :persona)

    @ventas = detalles_compra_vendedor
              .where.not(carrito_compra: { estado: [ "pendiente", "rechazada" ] })
              .order(created_at: :desc)

    solicitudes = detalles_compra_vendedor
                  .where(carrito_compra: { estado: "pendiente" })
                  .order("carrito_compra.fecha DESC NULLS LAST, detalle_compras.created_at DESC")

    @solicitudes_por_compra = solicitudes.group_by(&:carrito_compra)
  end

  def cargar_catalogo_modelos
    nvidia_gpus = {
      "Serie 1000 (Pascal)" => [
        "GTX 1050",
        "GTX 1050 Ti",
        "GTX 1060 3GB",
        "GTX 1060 6GB",
        "GTX 1070",
        "GTX 1070 Ti",
        "GTX 1080",
        "GTX 1080 Ti",
        "Titan X (Pascal)",
        "Titan Xp"
      ],
      "Serie 1600 (Turing)" => [
        "GTX 1630",
        "GTX 1650",
        "GTX 1650 Super",
        "GTX 1660",
        "GTX 1660 Super",
        "GTX 1660 Ti"
      ],
      "Serie 2000 (Turing RTX)" => [
        "RTX 2060",
        "RTX 2060 Super",
        "RTX 2070",
        "RTX 2070 Super",
        "RTX 2080",
        "RTX 2080 Super",
        "RTX 2080 Ti",
        "Titan RTX"
      ],
      "Serie 3000 (Ampere)" => [
        "RTX 3050",
        "RTX 3050 Ti (Laptop)",
        "RTX 3060",
        "RTX 3060 Ti",
        "RTX 3070",
        "RTX 3070 Ti",
        "RTX 3080",
        "RTX 3080 12GB",
        "RTX 3080 Ti",
        "RTX 3090",
        "RTX 3090 Ti",
        "RTX 3060 8GB",
        "RTX 3060 12GB"
      ],
      "Serie 4000 (Ada Lovelace)" => [
        "RTX 4050 (Laptop)",
        "RTX 4060",
        "RTX 4060 Ti 8GB",
        "RTX 4060 Ti 16GB",
        "RTX 4070",
        "RTX 4070 Super",
        "RTX 4070 Ti",
        "RTX 4070 Ti Super",
        "RTX 4080",
        "RTX 4080 Super",
        "RTX 4090",
        "RTX 4090 D"
      ],
      "Serie 5000 (Blackwell) - 2025/2026" => [
        "RTX 5050",
        "RTX 5060",
        "RTX 5060 Ti",
        "RTX 5070",
        "RTX 5070 Ti",
        "RTX 5080",
        "RTX 5090",
        "RTX 5090 D"
      ]
    }

    nvidia_modelos = nvidia_gpus.flat_map do |serie, modelos|
      modelos.map do |modelo|
        nombre = modelo.start_with?("Titan") ? "NVIDIA #{modelo}" : "NVIDIA GeForce #{modelo}"
        { nombre: nombre, descripcion: "GPU NVIDIA #{modelo} (#{serie})." }
      end
    end

    amd_gpus = {
      "Serie 5000 (RDNA 1) - 2019" => [
        "RX 5300",
        "RX 5300 XT",
        "RX 5500",
        "RX 5500 XT",
        "RX 5600",
        "RX 5600 XT",
        "RX 5700",
        "RX 5700 XT",
        "RX 5700 XT 50th Anniversary",
        "Radeon Pro W5500",
        "Radeon Pro W5700"
      ],
      "Serie 6000 (RDNA 2) - 2020/2021" => [
        "RX 6400",
        "RX 6450",
        "RX 6500 XT",
        "RX 6600",
        "RX 6600 XT",
        "RX 6650 XT",
        "RX 6700",
        "RX 6700 XT",
        "RX 6750 GRE",
        "RX 6750 XT",
        "RX 6800",
        "RX 6800 XT",
        "RX 6900 XT",
        "RX 6950 XT",
        "Radeon Pro W6600",
        "Radeon Pro W6800",
        "Radeon Pro W6900X"
      ],
      "Serie 7000 (RDNA 3) - 2022/2023" => [
        "RX 7600",
        "RX 7600 XT",
        "RX 7600 GRE",
        "RX 7700 XT",
        "RX 7800 XT",
        "RX 7900 GRE",
        "RX 7900 XT",
        "RX 7900 XTX",
        "Radeon Pro W7500",
        "Radeon Pro W7600",
        "Radeon Pro W7700",
        "Radeon Pro W7800",
        "Radeon Pro W7900"
      ],
      "Serie 8000 (RDNA 3+) - 2024/2025" => [
        "RX 8000 Series (Por anunciar)",
        "RX 8600 (Rumoreada)",
        "RX 8700 XT (Rumoreada)",
        "RX 8800 XT (Rumoreada)",
        "RX 8900 XTX (Rumoreada)"
      ],
      "Serie 9000 (RDNA 4) - 2025/2026" => [
        "RX 9060 (Rumoreada)",
        "RX 9070 (Rumoreada)",
        "RX 9070 XT (Rumoreada)",
        "RX 9080 XT (Rumoreada)",
        "RX 9090 XTX (Rumoreada)"
      ],
      "Legado (Transición - Polaris/Vega)" => [
        "RX 5700 (Ya listada arriba)",
        "Radeon VII (High-bandwidth Memory)",
        "RX 5500 (Ya listada)",
        "RX 5600 (Ya listada)"
      ]
    }

    amd_modelos = amd_gpus.flat_map do |serie, modelos|
      modelos.map do |modelo|
        { nombre: "AMD Radeon #{modelo}", descripcion: "GPU AMD #{modelo} (#{serie})." }
      end
    end

    amd_cpus = {
      "Ryzen 1000 (Zen 1) - 2017" => {
        "Serie" => [
          "Ryzen 3 1200",
          "Ryzen 3 1300X",
          "Ryzen 5 1400",
          "Ryzen 5 1500X",
          "Ryzen 5 1600",
          "Ryzen 5 1600X",
          "Ryzen 7 1700",
          "Ryzen 7 1700X",
          "Ryzen 7 1800X"
        ],
        "APUs" => [
          "Ryzen 3 2200G",
          "Ryzen 5 2400G"
        ],
        "Threadripper" => [
          "Ryzen Threadripper 1900X",
          "Ryzen Threadripper 1920X",
          "Ryzen Threadripper 1950X"
        ]
      },
      "Ryzen 2000 (Zen+) - 2018" => {
        "Serie" => [
          "Ryzen 3 2300X",
          "Ryzen 5 2500X",
          "Ryzen 5 2600",
          "Ryzen 5 2600X",
          "Ryzen 7 2700",
          "Ryzen 7 2700X"
        ],
        "APUs" => [
          "Ryzen 3 3200G",
          "Ryzen 5 3400G"
        ],
        "Threadripper" => [
          "Ryzen Threadripper 2920X",
          "Ryzen Threadripper 2950X",
          "Ryzen Threadripper 2970WX",
          "Ryzen Threadripper 2990WX"
        ]
      },
      "Ryzen 3000 (Zen 2) - 2019" => {
        "Serie" => [
          "Ryzen 3 3100",
          "Ryzen 3 3300X",
          "Ryzen 5 3500",
          "Ryzen 5 3500X",
          "Ryzen 5 3600",
          "Ryzen 5 3600X",
          "Ryzen 5 3600XT",
          "Ryzen 7 3700X",
          "Ryzen 7 3800X",
          "Ryzen 7 3800XT",
          "Ryzen 9 3900X",
          "Ryzen 9 3900XT",
          "Ryzen 9 3950X"
        ],
        "APUs" => [
          "Ryzen 3 4200G",
          "Ryzen 5 4600G",
          "Ryzen 7 4700G"
        ],
        "Threadripper" => [
          "Ryzen Threadripper 3960X",
          "Ryzen Threadripper 3970X",
          "Ryzen Threadripper 3990X"
        ]
      },
      "Ryzen 4000 (Zen 2 - Mobile/APU) - 2020" => {
        "Mobile" => [
          "Ryzen 3 4300U",
          "Ryzen 5 4500U",
          "Ryzen 5 4600U",
          "Ryzen 7 4700U",
          "Ryzen 7 4800U",
          "Ryzen 9 4900U",
          "Ryzen 5 4600H",
          "Ryzen 7 4800H",
          "Ryzen 9 4900H",
          "Ryzen 9 4900HS"
        ],
        "Desktop APUs" => [
          "Ryzen 3 4300G",
          "Ryzen 5 4600G",
          "Ryzen 7 4700G"
        ]
      },
      "Ryzen 5000 (Zen 3) - 2020/2021" => {
        "Serie" => [
          "Ryzen 5 5500",
          "Ryzen 5 5600",
          "Ryzen 5 5600X",
          "Ryzen 5 5600GT",
          "Ryzen 5 5600G",
          "Ryzen 7 5700",
          "Ryzen 7 5700X",
          "Ryzen 7 5700G",
          "Ryzen 7 5700X3D",
          "Ryzen 7 5800",
          "Ryzen 7 5800X",
          "Ryzen 7 5800X3D",
          "Ryzen 9 5900",
          "Ryzen 9 5900X",
          "Ryzen 9 5900XT",
          "Ryzen 9 5950X"
        ],
        "Threadripper" => [
          "Ryzen Threadripper 5940X",
          "Ryzen Threadripper 5950X",
          "Ryzen Threadripper 5960X",
          "Ryzen Threadripper 5970X",
          "Ryzen Threadripper 5990X"
        ],
        "Pro" => [
          "Ryzen 7 PRO 5750G",
          "Ryzen 5 PRO 5650G"
        ]
      },
      "Ryzen 6000 (Zen 3+ - Mobile) - 2022" => {
        "Mobile" => [
          "Ryzen 5 6600U",
          "Ryzen 5 6600H",
          "Ryzen 7 6800U",
          "Ryzen 7 6800H",
          "Ryzen 7 6800HS",
          "Ryzen 9 6900HX",
          "Ryzen 9 6980HX",
          "Ryzen 7 7730U",
          "Ryzen 5 7530U",
          "Ryzen 3 7330U"
        ]
      },
      "Ryzen 7000 (Zen 4) - 2022/2023" => {
        "Serie" => [
          "Ryzen 5 7500F",
          "Ryzen 5 7600",
          "Ryzen 5 7600X",
          "Ryzen 7 7700",
          "Ryzen 7 7700X",
          "Ryzen 7 7800X3D",
          "Ryzen 9 7900",
          "Ryzen 9 7900X",
          "Ryzen 9 7900X3D",
          "Ryzen 9 7950X",
          "Ryzen 9 7950X3D"
        ],
        "APUs" => [
          "Ryzen 5 8500G",
          "Ryzen 5 8600G",
          "Ryzen 7 8700G"
        ],
        "Threadripper" => [
          "Ryzen Threadripper 7960X",
          "Ryzen Threadripper 7970X",
          "Ryzen Threadripper 7980X",
          "Ryzen Threadripper PRO 7965WX",
          "Ryzen Threadripper PRO 7975WX",
          "Ryzen Threadripper PRO 7985WX",
          "Ryzen Threadripper PRO 7995WX"
        ]
      },
      "Ryzen 8000 (Zen 4 - APU) - 2024" => {
        "Desktop APUs" => [
          "Ryzen 3 8300G",
          "Ryzen 5 8500G",
          "Ryzen 5 8600G",
          "Ryzen 7 8700G"
        ],
        "Mobile" => [
          "Ryzen 5 8540U",
          "Ryzen 5 8640U",
          "Ryzen 5 8640HS",
          "Ryzen 7 8840U",
          "Ryzen 7 8840HS",
          "Ryzen 7 8845HS",
          "Ryzen 9 8945HS"
        ]
      },
      "Ryzen 9000 (Zen 5) - 2024/2025" => {
        "Serie (Desktop)" => [
          "Ryzen 5 9600X",
          "Ryzen 7 9700X",
          "Ryzen 9 9900X",
          "Ryzen 9 9950X",
          "Ryzen 9 9950X3D",
          "Ryzen 7 9800X3D"
        ],
        "Mobile (Strix Point)" => [
          "Ryzen AI 9 HX 370",
          "Ryzen AI 9 365"
        ],
        "AI Series" => [
          "Ryzen AI 7 PRO 360",
          "Ryzen AI 9 HX PRO 370"
        ]
      },
      "Ryzen 10000 (Zen 6) - 2026/2027" => {
        "Próximos (Rumoreados)" => [
          "Ryzen 7 10600X",
          "Ryzen 9 10900X",
          "Ryzen 9 10950X",
          "Ryzen 9 10950X3D",
          "Ryzen Threadripper 10990X"
        ]
      },
      "AMD FX (Legado - Pre-Ryzen)" => {
        "FX Series" => [
          "FX-4300",
          "FX-6300",
          "FX-6350",
          "FX-8300",
          "FX-8320",
          "FX-8350",
          "FX-8370",
          "FX-9370",
          "FX-9590"
        ]
      }
    }

    amd_cpu_modelos = amd_cpus.flat_map do |generacion, grupos|
      grupos.flat_map do |segmento, modelos|
        modelos.map do |modelo|
          { nombre: "AMD #{modelo}", descripcion: "CPU AMD #{modelo} (#{generacion} - #{segmento})." }
        end
      end
    end

    intel_cpus = {
      "4ª Generación (Haswell) - 2013/2014" => {
        "Core i3" => [
          "i3-4130",
          "i3-4130T",
          "i3-4150",
          "i3-4150T",
          "i3-4160",
          "i3-4160T",
          "i3-4170",
          "i3-4170T",
          "i3-4330",
          "i3-4330TE",
          "i3-4340",
          "i3-4340TE",
          "i3-4350",
          "i3-4350T",
          "i3-4360",
          "i3-4360T",
          "i3-4370",
          "i3-4370T"
        ],
        "Core i5" => [
          "i5-4430",
          "i5-4430S",
          "i5-4440",
          "i5-4440S",
          "i5-4460",
          "i5-4460S",
          "i5-4460T",
          "i5-4570",
          "i5-4570S",
          "i5-4570T",
          "i5-4590",
          "i5-4590S",
          "i5-4590T",
          "i5-4670",
          "i5-4670K",
          "i5-4670S",
          "i5-4670T",
          "i5-4690",
          "i5-4690K",
          "i5-4690S",
          "i5-4690T"
        ],
        "Core i7" => [
          "i7-4770",
          "i7-4770K",
          "i7-4770S",
          "i7-4770T",
          "i7-4771",
          "i7-4785T",
          "i7-4790",
          "i7-4790K",
          "i7-4790S",
          "i7-4790T"
        ],
        "Xeon E3" => [
          "E3-1220 v3",
          "E3-1225 v3",
          "E3-1230 v3",
          "E3-1231 v3",
          "E3-1240 v3",
          "E3-1245 v3",
          "E3-1270 v3",
          "E3-1275 v3",
          "E3-1280 v3",
          "E3-1285 v3"
        ]
      },
      "5ª Generación (Broadwell) - 2015" => {
        "Core i5" => [
          "i5-5575R",
          "i5-5675C",
          "i5-5675R"
        ],
        "Core i7" => [
          "i7-5775C",
          "i7-5775R",
          "i7-5950HQ"
        ],
        "Mobile" => [
          "i5-5200U",
          "i5-5250U",
          "i5-5287U",
          "i5-5350U",
          "i7-5500U",
          "i7-5550U",
          "i7-5557U",
          "i7-5600U",
          "i7-5650U",
          "i7-5700HQ",
          "i7-5750HQ",
          "i7-5850HQ",
          "i7-5950HQ"
        ]
      },
      "6ª Generación (Skylake) - 2015/2016" => {
        "Core i3" => [
          "i3-6098P",
          "i3-6100",
          "i3-6100T",
          "i3-6100TE",
          "i3-6100U",
          "i3-6110U",
          "i3-6120T",
          "i3-6130",
          "i3-6130T",
          "i3-6150",
          "i3-6167U",
          "i3-6177U",
          "i3-6300",
          "i3-6300T",
          "i3-6320",
          "i3-6320T"
        ],
        "Core i5" => [
          "i5-6198DU",
          "i5-6200U",
          "i5-6260U",
          "i5-6267U",
          "i5-6287U",
          "i5-6300HQ",
          "i5-6300U",
          "i5-6350HQ",
          "i5-6360U",
          "i5-6400",
          "i5-6400T",
          "i5-6402P",
          "i5-6440EQ",
          "i5-6440HQ",
          "i5-6500",
          "i5-6500T",
          "i5-6500TE",
          "i5-6585R",
          "i5-6600",
          "i5-6600K",
          "i5-6600T",
          "i5-6685R"
        ],
        "Core i7" => [
          "i7-6498DU",
          "i7-6500U",
          "i7-6560U",
          "i7-6567U",
          "i7-6600U",
          "i7-6650U",
          "i7-6660U",
          "i7-6700",
          "i7-6700HQ",
          "i7-6700K",
          "i7-6700T",
          "i7-6700TE",
          "i7-6770HQ",
          "i7-6785R",
          "i7-6820EQ",
          "i7-6820HK",
          "i7-6820HQ",
          "i7-6870HQ",
          "i7-6900K",
          "i7-6920HQ",
          "i7-6950X",
          "i7-6960X"
        ],
        "Xeon E3" => [
          "E3-1220 v5",
          "E3-1225 v5",
          "E3-1230 v5",
          "E3-1240 v5",
          "E3-1245 v5",
          "E3-1260L v5",
          "E3-1270 v5",
          "E3-1275 v5",
          "E3-1280 v5"
        ]
      },
      "7ª Generación (Kaby Lake) - 2017" => {
        "Core i3" => [
          "i3-7100",
          "i3-7100T",
          "i3-7100U",
          "i3-7110U",
          "i3-7120",
          "i3-7130U",
          "i3-7150U",
          "i3-7167U",
          "i3-7300",
          "i3-7300T",
          "i3-7320",
          "i3-7340",
          "i3-7350K",
          "i3-7367U",
          "i3-7370"
        ],
        "Core i5" => [
          "i5-7200U",
          "i5-7260U",
          "i5-7267U",
          "i5-7287U",
          "i5-7300HQ",
          "i5-7300U",
          "i5-7360U",
          "i5-7400",
          "i5-7400T",
          "i5-7440EQ",
          "i5-7440HQ",
          "i5-7500",
          "i5-7500T",
          "i5-7600",
          "i5-7600K",
          "i5-7600T",
          "i5-7640X"
        ],
        "Core i7" => [
          "i7-7500U",
          "i7-7560U",
          "i7-7567U",
          "i7-7600U",
          "i7-7660U",
          "i7-7700",
          "i7-7700HQ",
          "i7-7700K",
          "i7-7700T",
          "i7-7740X",
          "i7-7800X",
          "i7-7820HQ",
          "i7-7820X",
          "i7-7900X",
          "i7-7920HQ",
          "i7-7960X",
          "i7-7980XE"
        ],
        "Core i9" => [
          "i9-7900X",
          "i9-7920X",
          "i9-7940X",
          "i9-7960X",
          "i9-7980XE"
        ]
      },
      "8ª Generación (Coffee Lake) - 2017/2018" => {
        "Core i3" => [
          "i3-8100",
          "i3-8100T",
          "i3-8109U",
          "i3-8120",
          "i3-8130U",
          "i3-8140",
          "i3-8145U",
          "i3-8300",
          "i3-8300T",
          "i3-8350K",
          "i3-8350"
        ],
        "Core i5" => [
          "i5-8200Y",
          "i5-8250U",
          "i5-8259U",
          "i5-8260U",
          "i5-8265U",
          "i5-8269U",
          "i5-8300H",
          "i5-8305G",
          "i5-8350U",
          "i5-8365U",
          "i5-8400",
          "i5-8400H",
          "i5-8400T",
          "i5-8500",
          "i5-8500T",
          "i5-8550U",
          "i5-8600",
          "i5-8600K",
          "i5-8600T",
          "i5-8650U"
        ],
        "Core i7" => [
          "i7-8550U",
          "i7-8559U",
          "i7-8565U",
          "i7-8569U",
          "i7-8650U",
          "i7-8665U",
          "i7-8700",
          "i7-8700B",
          "i7-8700K",
          "i7-8700T",
          "i7-8750H",
          "i7-8809G",
          "i7-8850H",
          "i7-9700K",
          "i7-9700KF",
          "i7-9700T"
        ],
        "Core i9" => [
          "i9-8950HK",
          "i9-9900K",
          "i9-9900KF",
          "i9-9900KS",
          "i9-9900X",
          "i9-9920X",
          "i9-9940X",
          "i9-9960X",
          "i9-9980XE"
        ]
      },
      "9ª Generación (Coffee Lake Refresh) - 2018/2019" => {
        "Core i3" => [
          "i3-9100",
          "i3-9100F",
          "i3-9100T",
          "i3-9300",
          "i3-9300T",
          "i3-9320",
          "i3-9350K",
          "i3-9350KF"
        ],
        "Core i5" => [
          "i5-9400",
          "i5-9400F",
          "i5-9400T",
          "i5-9500",
          "i5-9500F",
          "i5-9500T",
          "i5-9600",
          "i5-9600K",
          "i5-9600KF",
          "i5-9600T"
        ],
        "Core i7" => [
          "i7-9700",
          "i7-9700F",
          "i7-9700K",
          "i7-9700KF",
          "i7-9700T"
        ],
        "Core i9" => [
          "i9-9900",
          "i9-9900T",
          "i9-9900K",
          "i9-9900KF",
          "i9-9900KS"
        ],
        "Xeon E" => [
          "E-2104G",
          "E-2124",
          "E-2124G",
          "E-2126G",
          "E-2134",
          "E-2136",
          "E-2144G",
          "E-2146G",
          "E-2174G",
          "E-2176G",
          "E-2186G"
        ]
      },
      "10ª Generación (Comet Lake) - 2020" => {
        "Core i3" => [
          "i3-10100",
          "i3-10100F",
          "i3-10100T",
          "i3-10105",
          "i3-10105F",
          "i3-10105T",
          "i3-10300",
          "i3-10300T",
          "i3-10305",
          "i3-10305T",
          "i3-10320"
        ],
        "Core i5" => [
          "i5-10400",
          "i5-10400F",
          "i5-10400T",
          "i5-10500",
          "i5-10500T",
          "i5-10505",
          "i5-10600",
          "i5-10600K",
          "i5-10600KF",
          "i5-10600T"
        ],
        "Core i7" => [
          "i7-10700",
          "i7-10700F",
          "i7-10700K",
          "i7-10700KF",
          "i7-10700T",
          "i7-10750H",
          "i7-10850H",
          "i7-10870H",
          "i7-10875H"
        ],
        "Core i9" => [
          "i9-10850K",
          "i9-10900",
          "i9-10900F",
          "i9-10900K",
          "i9-10900KF",
          "i9-10900T",
          "i9-10910",
          "i9-10920X",
          "i9-10940X",
          "i9-10980XE"
        ],
        "Xeon W" => [
          "W-1250",
          "W-1250P",
          "W-1270",
          "W-1270P",
          "W-1290",
          "W-1290P",
          "W-1290T"
        ]
      },
      "11ª Generación (Rocket Lake) - 2021" => {
        "Core i5" => [
          "i5-11400",
          "i5-11400F",
          "i5-11400T",
          "i5-11500",
          "i5-11500T",
          "i5-11600",
          "i5-11600K",
          "i5-11600KF",
          "i5-11600T"
        ],
        "Core i7" => [
          "i7-11700",
          "i7-11700F",
          "i7-11700K",
          "i7-11700KF",
          "i7-11700T"
        ],
        "Core i9" => [
          "i9-11900",
          "i9-11900F",
          "i9-11900K",
          "i9-11900KF",
          "i9-11900T"
        ],
        "Xeon W" => [
          "W-1370",
          "W-1370P",
          "W-1390",
          "W-1390P",
          "W-1390T"
        ]
      },
      "12ª Generación (Alder Lake) - 2021/2022" => {
        "Core i3" => [
          "i3-12100",
          "i3-12100F",
          "i3-12100T",
          "i3-12300",
          "i3-12300T",
          "i3-14100"
        ],
        "Core i5" => [
          "i5-12400",
          "i5-12400F",
          "i5-12400T",
          "i5-12500",
          "i5-12500T",
          "i5-12600",
          "i5-12600K",
          "i5-12600KF",
          "i5-12600T",
          "i5-12450H",
          "i5-12500H"
        ],
        "Core i7" => [
          "i7-12700",
          "i7-12700F",
          "i7-12700K",
          "i7-12700KF",
          "i7-12700T",
          "i7-12650H",
          "i7-1260P",
          "i7-12700H",
          "i7-12800H",
          "i7-1280P"
        ],
        "Core i9" => [
          "i9-12900",
          "i9-12900F",
          "i9-12900K",
          "i9-12900KF",
          "i9-12900KS",
          "i9-12900T",
          "i9-12900HX",
          "i9-12950HX",
          "i9-13900HK"
        ],
        "Xeon W" => [
          "W-3300",
          "W-3305",
          "W-3310",
          "W-3320",
          "W-3335",
          "W-3345",
          "W-3365",
          "W-3375"
        ]
      },
      "13ª Generación (Raptor Lake) - 2022/2023" => {
        "Core i3" => [
          "i3-13100",
          "i3-13100F",
          "i3-13100T",
          "i3-14100",
          "i3-14100F",
          "i3-14100T"
        ],
        "Core i5" => [
          "i5-13400",
          "i5-13400F",
          "i5-13400T",
          "i5-13500",
          "i5-13500T",
          "i5-13600",
          "i5-13600K",
          "i5-13600KF",
          "i5-13600T",
          "i5-13420H",
          "i5-13500H",
          "i5-13600H"
        ],
        "Core i7" => [
          "i7-13700",
          "i7-13700F",
          "i7-13700K",
          "i7-13700KF",
          "i7-13700T",
          "i7-13700H",
          "i7-13800H",
          "i7-13620H",
          "i7-13705H",
          "i7-1370P"
        ],
        "Core i9" => [
          "i9-13900",
          "i9-13900F",
          "i9-13900K",
          "i9-13900KF",
          "i9-13900KS",
          "i9-13900T",
          "i9-13900HX",
          "i9-13950HX",
          "i9-13980HX",
          "i9-13900HK"
        ]
      },
      "14ª Generación (Raptor Lake Refresh) - 2023/2024" => {
        "Core i3" => [
          "i3-14100",
          "i3-14100F",
          "i3-14100T",
          "i3-14300",
          "i3-14300T"
        ],
        "Core i5" => [
          "i5-14400",
          "i5-14400F",
          "i5-14400T",
          "i5-14500",
          "i5-14500T",
          "i5-14600",
          "i5-14600K",
          "i5-14600KF",
          "i5-14600T"
        ],
        "Core i7" => [
          "i7-14700",
          "i7-14700F",
          "i7-14700K",
          "i7-14700KF",
          "i7-14700T"
        ],
        "Core i9" => [
          "i9-14900",
          "i9-14900F",
          "i9-14900K",
          "i9-14900KF",
          "i9-14900KS",
          "i9-14900T"
        ]
      },
      "Core Ultra 100 (Meteor Lake) - 2023/2024" => {
        "Core Ultra 5" => [
          "Ultra 5 125H",
          "Ultra 5 125U",
          "Ultra 5 134U",
          "Ultra 5 135H",
          "Ultra 5 135U",
          "Ultra 5 125HL",
          "Ultra 5 145H"
        ],
        "Core Ultra 7" => [
          "Ultra 7 155H",
          "Ultra 7 155U",
          "Ultra 7 164U",
          "Ultra 7 165H",
          "Ultra 7 165U",
          "Ultra 7 155HL",
          "Ultra 7 165HL"
        ],
        "Core Ultra 9" => [
          "Ultra 9 185H",
          "Ultra 9 185HL",
          "Ultra 9 185UL"
        ]
      },
      "Core Ultra 200 (Arrow Lake/Lunar Lake) - 2024/2025" => {
        "Core Ultra 5" => [
          "Ultra 5 225",
          "Ultra 5 225F",
          "Ultra 5 225T",
          "Ultra 5 245K",
          "Ultra 5 245KF",
          "Ultra 5 225H",
          "Ultra 5 226V",
          "Ultra 5 228V",
          "Ultra 5 235",
          "Ultra 5 240"
        ],
        "Core Ultra 7" => [
          "Ultra 7 255",
          "Ultra 7 255T",
          "Ultra 7 265K",
          "Ultra 7 265KF",
          "Ultra 7 265",
          "Ultra 7 265T",
          "Ultra 7 256V",
          "Ultra 7 258V",
          "Ultra 7 268V"
        ],
        "Core Ultra 9" => [
          "Ultra 9 275",
          "Ultra 9 275T",
          "Ultra 9 285",
          "Ultra 9 285K",
          "Ultra 9 285T",
          "Ultra 9 288V",
          "Ultra 9 285HX"
        ]
      },
      "Core Ultra 300 (Panther Lake) - 2026" => {
        "Próximos (Rumoreados)" => [
          "Ultra 5 330",
          "Ultra 5 340",
          "Ultra 7 350",
          "Ultra 7 360",
          "Ultra 9 380",
          "Ultra 9 390",
          "Ultra 9 395"
        ]
      },
      "Intel Atom/Celeron/Pentium (Legacy)" => {
        "Celeron" => [
          "G4900",
          "G4900T",
          "G4920",
          "G4930",
          "G4930T",
          "G4950",
          "G5900",
          "G5900T",
          "G5905",
          "G5905T",
          "G5920",
          "G5925"
        ],
        "Pentium" => [
          "G5400",
          "G5400T",
          "G5420",
          "G5420T",
          "G5500",
          "G5500T",
          "G5600",
          "G5600T",
          "G5620",
          "G6400",
          "G6400T",
          "G6405",
          "G6405T",
          "G6500",
          "G6500T",
          "G6600",
          "G6605",
          "G7400",
          "G7400T",
          "G7420"
        ],
        "Atom" => [
          "C3300",
          "C3338",
          "C3436L",
          "C3508",
          "C3538",
          "C3558",
          "C3708",
          "C3750",
          "C3758",
          "C3808",
          "C3830",
          "C3850",
          "C3950",
          "C3955",
          "C3958"
        ]
      }
    }

    intel_cpu_modelos = intel_cpus.flat_map do |generacion, grupos|
      grupos.flat_map do |segmento, modelos|
        modelos.map do |modelo|
          { nombre: "Intel #{modelo}", descripcion: "CPU Intel #{modelo} (#{generacion} - #{segmento})." }
        end
      end
    end

    fuentes_poder = [
      { marca: "Corsair", modelo: "CV450", potencia: 450, certificacion: "80+ Bronze", modular: "No" },
      { marca: "EVGA", modelo: "400 N1", potencia: 400, certificacion: "80+", modular: "No" },
      { marca: "Thermaltake", modelo: "Smart 430W", potencia: 430, certificacion: "80+", modular: "No" },
      { marca: "Cooler Master", modelo: "Elite V3 400W", potencia: 400, certificacion: "80+", modular: "No" },
      { marca: "SeaSonic", modelo: "S12III 450W", potencia: 450, certificacion: "80+ Bronze", modular: "No" },
      { marca: "be quiet!", modelo: "System Power 9 400W", potencia: 400, certificacion: "80+ Bronze", modular: "No" },
      { marca: "Gigabyte", modelo: "P450B", potencia: 450, certificacion: "80+ Bronze", modular: "No" },
      { marca: "Corsair", modelo: "CV550", potencia: 550, certificacion: "80+ Bronze", modular: "No" },
      { marca: "Corsair", modelo: "CX550M", potencia: 550, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "EVGA", modelo: "500 W1", potencia: 500, certificacion: "80+", modular: "No" },
      { marca: "EVGA", modelo: "500 BQ", potencia: 500, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "Thermaltake", modelo: "Smart 500W", potencia: 500, certificacion: "80+", modular: "No" },
      { marca: "Thermaltake", modelo: "Smart BM2 550W", potencia: 550, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "Cooler Master", modelo: "MWE 550W", potencia: 550, certificacion: "80+ Bronze", modular: "No" },
      { marca: "Cooler Master", modelo: "MWE 550W Gold", potencia: 550, certificacion: "80+ Gold", modular: "Full" },
      { marca: "SeaSonic", modelo: "S12III 550W", potencia: 550, certificacion: "80+ Bronze", modular: "No" },
      { marca: "SeaSonic", modelo: "Focus Gold 550W", potencia: 550, certificacion: "80+ Gold", modular: "Full" },
      { marca: "be quiet!", modelo: "System Power 10 550W", potencia: 550, certificacion: "80+ Bronze", modular: "No" },
      { marca: "be quiet!", modelo: "Pure Power 11 500W", potencia: 500, certificacion: "80+ Gold", modular: "Semi" },
      { marca: "Gigabyte", modelo: "P550B", potencia: 550, certificacion: "80+ Bronze", modular: "No" },
      { marca: "MSI", modelo: "MAG A550BN", potencia: 550, certificacion: "80+ Bronze", modular: "No" },
      { marca: "XPG", modelo: "Pylon 550W", potencia: 550, certificacion: "80+ Bronze", modular: "No" },
      { marca: "Corsair", modelo: "CV650", potencia: 650, certificacion: "80+ Bronze", modular: "No" },
      { marca: "Corsair", modelo: "CX650M", potencia: 650, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "Corsair", modelo: "RM650e", potencia: 650, certificacion: "80+ Gold", modular: "Full" },
      { marca: "EVGA", modelo: "600 W1", potencia: 600, certificacion: "80+", modular: "No" },
      { marca: "EVGA", modelo: "600 BQ", potencia: 600, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "EVGA", modelo: "650 B5", potencia: 650, certificacion: "80+ Bronze", modular: "Full" },
      { marca: "Thermaltake", modelo: "Smart 600W", potencia: 600, certificacion: "80+", modular: "No" },
      { marca: "Thermaltake", modelo: "Smart BM2 650W", potencia: 650, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "Thermaltake", modelo: "GF1 650W", potencia: 650, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Cooler Master", modelo: "MWE 650W", potencia: 650, certificacion: "80+ Bronze", modular: "No" },
      { marca: "Cooler Master", modelo: "MWE 650W Gold", potencia: 650, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Cooler Master", modelo: "V650 Gold", potencia: 650, certificacion: "80+ Gold", modular: "Full" },
      { marca: "SeaSonic", modelo: "S12III 650W", potencia: 650, certificacion: "80+ Bronze", modular: "No" },
      { marca: "SeaSonic", modelo: "Focus Gold 650W", potencia: 650, certificacion: "80+ Gold", modular: "Full" },
      { marca: "SeaSonic", modelo: "Core GC 650W", potencia: 650, certificacion: "80+ Gold", modular: "Semi" },
      { marca: "be quiet!", modelo: "Pure Power 11 600W", potencia: 600, certificacion: "80+ Gold", modular: "Semi" },
      { marca: "be quiet!", modelo: "Straight Power 11 650W", potencia: 650, certificacion: "80+ Gold", 
modular: "Full" },
      { marca: "Gigabyte", modelo: "P650B", potencia: 650, certificacion: "80+ Bronze", modular: "No" },
      { marca: "Gigabyte", modelo: "UD650GM", potencia: 650, certificacion: "80+ Gold", modular: "Full" },
      { marca: "MSI", modelo: "MAG A650BN", potencia: 650, certificacion: "80+ Bronze", modular: "No" },
      { marca: "MSI", modelo: "MAG A650GL", potencia: 650, certificacion: "80+ Gold", modular: "Full" },
      { marca: "XPG", modelo: "Pylon 650W", potencia: 650, certificacion: "80+ Bronze", modular: "No" },
      { marca: "XPG", modelo: "Core Reactor 650W", potencia: 650, certificacion: "80+ Gold", modular: "Full" },
      { marca: "ASUS", modelo: "TUF Gaming 650W", potencia: 650, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "NZXT", modelo: "C650 Bronze", potencia: 650, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "NZXT", modelo: "C650 Gold", potencia: 650, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Corsair", modelo: "RM750e", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Corsair", modelo: "RM750x", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Corsair", modelo: "HX750", potencia: 750, certificacion: "80+ Platinum", modular: "Full" },
      { marca: "EVGA", modelo: "700 BQ", potencia: 700, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "EVGA", modelo: "750 B5", potencia: 750, certificacion: "80+ Bronze", modular: "Full" },
      { marca: "EVGA", modelo: "750 GQ", potencia: 750, certificacion: "80+ Gold", modular: "Semi" },
      { marca: "EVGA", modelo: "SuperNOVA 750 GT", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Thermaltake", modelo: "Smart BM2 750W", potencia: 750, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "Thermaltake", modelo: "GF1 750W", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Thermaltake", modelo: "Toughpower GF3 750W", potencia: 750, certificacion: "80+ Gold", 
modular: "Full" },
      { marca: "Cooler Master", modelo: "MWE 750W Gold", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Cooler Master", modelo: "V750 Gold", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Cooler Master", modelo: "XG750 Platinum", potencia: 750, certificacion: "80+ Platinum", 
modular: "Full" },
      { marca: "SeaSonic", modelo: "Focus Gold 750W", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "SeaSonic", modelo: "Focus Plus Platinum 750W", potencia: 750, certificacion: "80+ Platinum", 
modular: "Full" },
      { marca: "SeaSonic", modelo: "Prime TX-750", potencia: 750, certificacion: "80+ Titanium", modular: "Full" },
      { marca: "be quiet!", modelo: "Pure Power 12 M 750W", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "be quiet!", modelo: "Straight Power 12 750W", potencia: 750, certificacion: "80+ Platinum", 
modular: "Full" },
      { marca: "Gigabyte", modelo: "UD750GM", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Gigabyte", modelo: "GP-AP750GM", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "MSI", modelo: "MAG A750GL", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "MSI", modelo: "MPG A750GF", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "XPG", modelo: "Core Reactor 750W", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "ASUS", modelo: "ROG Strix 750W", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "ASUS", modelo: "TUF Gaming 750W", potencia: 750, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "NZXT", modelo: "C750 Bronze", potencia: 750, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "NZXT", modelo: "C750 Gold", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "FSP", modelo: "Hydro Pro 700W", potencia: 700, certificacion: "80+ Bronze", modular: "Semi" },
      { marca: "FSP", modelo: "Hydro G Pro 750W", potencia: 750, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Corsair", modelo: "RM850e", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Corsair", modelo: "RM850x", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Corsair", modelo: "HX850", potencia: 850, certificacion: "80+ Platinum", modular: "Full" },
      { marca: "EVGA", modelo: "850 B5", potencia: 850, certificacion: "80+ Bronze", modular: "Full" },
      { marca: "EVGA", modelo: "850 GQ", potencia: 850, certificacion: "80+ Gold", modular: "Semi" },
      { marca: "EVGA", modelo: "SuperNOVA 850 GT", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "EVGA", modelo: "SuperNOVA 850 P6", potencia: 850, certificacion: "80+ Platinum", modular: "Full" },
      { marca: "Thermaltake", modelo: "GF1 850W", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Thermaltake", modelo: "Toughpower GF3 850W", potencia: 850, certificacion: "80+ Gold", 
modular: "Full" },
      { marca: "Cooler Master", modelo: "MWE 850W Gold", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Cooler Master", modelo: "V850 Gold", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "SeaSonic", modelo: "Focus Gold 850W", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "SeaSonic", modelo: "Focus Plus Platinum 850W", potencia: 850, certificacion: "80+ Platinum", 
modular: "Full" },
      { marca: "SeaSonic", modelo: "Prime TX-850", potencia: 850, certificacion: "80+ Titanium", modular: "Full" },
      { marca: "be quiet!", modelo: "Pure Power 12 M 850W", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "be quiet!", modelo: "Straight Power 12 850W", potencia: 850, certificacion: "80+ Platinum", 
modular: "Full" },
      { marca: "Gigabyte", modelo: "UD850GM", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "MSI", modelo: "MAG A850GL", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "MSI", modelo: "MPG A850GF", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "XPG", modelo: "Core Reactor 850W", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "ASUS", modelo: "ROG Strix 850W", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "ASUS", modelo: "ROG Thor 850W", potencia: 850, certificacion: "80+ Platinum", modular: "Full" },
      { marca: "NZXT", modelo: "C850 Gold", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "FSP", modelo: "Hydro G Pro 850W", potencia: 850, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Corsair", modelo: "RM1000e", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Corsair", modelo: "RM1000x", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Corsair", modelo: "HX1000", potencia: 1000, certificacion: "80+ Platinum", modular: "Full" },
      { marca: "Corsair", modelo: "AX1000", potencia: 1000, certificacion: "80+ Titanium", modular: "Full" },
      { marca: "EVGA", modelo: "1000 B5", potencia: 1000, certificacion: "80+ Bronze", modular: "Full" },
      { marca: "EVGA", modelo: "SuperNOVA 1000 GT", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "EVGA", modelo: "SuperNOVA 1000 P6", potencia: 1000, certificacion: "80+ Platinum", modular: "Full" },
      { marca: "Thermaltake", modelo: "GF1 1000W", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Thermaltake", modelo: "Toughpower GF3 1000W", potencia: 1000, certificacion: "80+ Gold", 
modular: "Full" },
      { marca: "Thermaltake", modelo: "Toughpower iRGB Plus 1000W", potencia: 1000, certificacion: "80+ Platinum", 
modular: "Full" },
      { marca: "Cooler Master", modelo: "MWE 1000W Gold", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Cooler Master", modelo: "V1000 Gold", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "Cooler Master", modelo: "XG1000 Platinum", potencia: 1000, certificacion: "80+ Platinum", 
modular: "Full" },
      { marca: "SeaSonic", modelo: "Focus Gold 1000W", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "SeaSonic", modelo: "Prime Platinum 1000W", potencia: 1000, certificacion: "80+ Platinum", 
modular: "Full" },
      { marca: "SeaSonic", modelo: "Prime TX-1000", potencia: 1000, certificacion: "80+ Titanium", modular: "Full" },
      { marca: "be quiet!", modelo: "Pure Power 12 M 1000W", potencia: 1000, certificacion: "80+ Gold", 
modular: "Full" },
      { marca: "be quiet!", modelo: "Straight Power 12 1000W", potencia: 1000, certificacion: "80+ Platinum", 
modular: "Full" },
      { marca: "be quiet!", modelo: "Dark Power 13 1000W", potencia: 1000, certificacion: "80+ Titanium", 
modular: "Full" },
      { marca: "Gigabyte", modelo: "UD1000GM", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "MSI", modelo: "MAG A1000GL", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "MSI", modelo: "MPG A1000G", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "MSI", modelo: "MEG Ai1000P", potencia: 1000, certificacion: "80+ Platinum", modular: "Full" },
      { marca: "XPG", modelo: "Core Reactor 1000W", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "XPG", modelo: "Cybercore 1000W", potencia: 1000, certificacion: "80+ Platinum", modular: "Full" },
      { marca: "ASUS", modelo: "ROG Strix 1000W", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "ASUS", modelo: "ROG Thor 1000W", potencia: 1000, certificacion: "80+ Platinum", modular: "Full" },
      { marca: "NZXT", modelo: "C1000 Gold", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "FSP", modelo: "Hydro G Pro 1000W", potencia: 1000, certificacion: "80+ Gold", modular: "Full" },
      { marca: "FSP", modelo: "Hydro PTM Pro 1000W", potencia: 1000, certificacion: "80+ Platinum", modular: "Full" }
    ]

    psu_por_marca = fuentes_poder.group_by { |item| item[:marca] }
    psu_modelos = psu_por_marca.transform_values do |items|
      items.map do |item|
        nombre = "#{item[:marca]} #{item[:modelo]}"
        descripcion = "Fuente #{item[:potencia]}W #{item[:certificacion]} (#{item[:modular]} modular)."
        { nombre: nombre, descripcion: descripcion }
      end
    end

    # Lista de SSDs por marca y capacidad (Almacenamiento)
    ssd_list = [
      { marca: "Kingston", modelo: "A400", capacidad: 120, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Kingston", modelo: "A400", capacidad: 240, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Kingston", modelo: "NV2", capacidad: 250, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Kingston", modelo: "KC3000", capacidad: 256, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "870 EVO", capacidad: 250, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Samsung", modelo: "980", capacidad: 250, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "PM981a", capacidad: 256, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Green", capacidad: 120, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Western Digital", modelo: "Green", capacidad: 240, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Western Digital", modelo: "Blue SN570", capacidad: 250, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "BX500", capacidad: 120, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Crucial", modelo: "BX500", capacidad: 240, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Crucial", modelo: "P3", capacidad: 250, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "SU630", capacidad: 120, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "ADATA", modelo: "SU650", capacidad: 240, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "ADATA", modelo: "XPG SX6000 Pro", capacidad: 256, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "PNY", modelo: "CS900", capacidad: 120, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "PNY", modelo: "CS900", capacidad: 250, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Team Group", modelo: "GX2", capacidad: 128, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Team Group", modelo: "GX2", capacidad: 256, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Silicon Power", modelo: "A55", capacidad: 128, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Silicon Power", modelo: "A55", capacidad: 256, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Lexar", modelo: "NS100", capacidad: 128, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Lexar", modelo: "NM620", capacidad: 256, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Gigabyte", modelo: "GP-GSTFS31120GND", capacidad: 120, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Gigabyte", modelo: "GP-GSTFS31240GNTD", capacidad: 240, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Kingston", modelo: "A400", capacidad: 480, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Kingston", modelo: "KC3000", capacidad: 512, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "870 EVO", capacidad: 500, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Samsung", modelo: "870 QVO", capacidad: 512, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Samsung", modelo: "980", capacidad: 500, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "990 PRO", capacidad: 512, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Green", capacidad: 480, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Western Digital", modelo: "Blue SA510", capacidad: 500, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Western Digital", modelo: "Blue SN570", capacidad: 500, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Black SN770", capacidad: 500, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "BX500", capacidad: 480, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Crucial", modelo: "MX500", capacidad: 500, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Crucial", modelo: "P3", capacidad: 500, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "P5 Plus", capacidad: 500, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "SU650", capacidad: 480, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "ADATA", modelo: "XPG GAMMIX S50 Lite", capacidad: 512, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "XPG SX8200 Pro", capacidad: 512, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "PNY", modelo: "CS900", capacidad: 480, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "PNY", modelo: "CS1030", capacidad: 500, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Team Group", modelo: "GX2", capacidad: 480, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Team Group", modelo: "MP33", capacidad: 512, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Silicon Power", modelo: "A55", capacidad: 512, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Silicon Power", modelo: "P34A60", capacidad: 512, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Lexar", modelo: "NS100", capacidad: 512, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Lexar", modelo: "NM760", capacidad: 512, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Gigabyte", modelo: "GP-GSTFS31512GNTD", capacidad: 512, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Gigabyte", modelo: "AORUS Gen4 5000E", capacidad: 500, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Seagate", modelo: "BarraCuda Q5", capacidad: 500, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Kingston", modelo: "A400", capacidad: 960, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Kingston", modelo: "NV2", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Kingston", modelo: "KC3000", capacidad: 1024, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Kingston", modelo: "FURY Renegade", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "870 EVO", capacidad: 1000, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Samsung", modelo: "870 QVO", capacidad: 1024, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Samsung", modelo: "980", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "980 PRO", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "990 PRO", capacidad: 1024, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Green", capacidad: 960, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Western Digital", modelo: "Blue SA510", capacidad: 1000, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Western Digital", modelo: "Blue SN570", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Black SN770", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Black SN850X", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "BX500", capacidad: 960, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Crucial", modelo: "MX500", capacidad: 1000, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Crucial", modelo: "P3", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "P3 Plus", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "P5 Plus", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "SU630", capacidad: 960, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "ADATA", modelo: "XPG GAMMIX S50 Lite", capacidad: 1024, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "XPG SX8200 Pro", capacidad: 1024, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "Legend 960", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "PNY", modelo: "CS900", capacidad: 960, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "PNY", modelo: "CS1030", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "PNY", modelo: "CS2140", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Team Group", modelo: "GX2", capacidad: 1024, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Team Group", modelo: "MP33", capacidad: 1024, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Team Group", modelo: "MP44L", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Silicon Power", modelo: "A55", capacidad: 1024, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Silicon Power", modelo: "P34A60", capacidad: 1024, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Silicon Power", modelo: "US70", capacidad: 1024, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Lexar", modelo: "NS100", capacidad: 1024, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Lexar", modelo: "NM620", capacidad: 1024, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Lexar", modelo: "NM760", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Gigabyte", modelo: "GP-GSTFS31100GNTD", capacidad: 1000, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Gigabyte", modelo: "AORUS Gen4 7000s", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Seagate", modelo: "BarraCuda Q5", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Seagate", modelo: "FireCuda 530", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "MSI", modelo: "SPATIUM M390", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "MSI", modelo: "SPATIUM M470", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Corsair", modelo: "MP600 CORE", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Corsair", modelo: "MP600 PRO", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Sabrent", modelo: "Rocket Q4", capacidad: 1000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Kingston", modelo: "A400", capacidad: 1920, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Kingston", modelo: "NV2", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Kingston", modelo: "KC3000", capacidad: 2048, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Kingston", modelo: "FURY Renegade", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "870 EVO", capacidad: 2000, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Samsung", modelo: "870 QVO", capacidad: 2048, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Samsung", modelo: "980 PRO", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "990 PRO", capacidad: 2048, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Blue SN570", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Black SN770", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Black SN850X", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "MX500", capacidad: 2000, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Crucial", modelo: "P3", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "P3 Plus", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "P5 Plus", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "XPG GAMMIX S50 Lite", capacidad: 2048, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "XPG SX8200 Pro", capacidad: 2048, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "Legend 960", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "PNY", modelo: "CS1030", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "PNY", modelo: "CS2140", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Team Group", modelo: "MP33", capacidad: 2048, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Team Group", modelo: "MP44L", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Silicon Power", modelo: "P34A60", capacidad: 2048, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Silicon Power", modelo: "US70", capacidad: 2048, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Lexar", modelo: "NM620", capacidad: 2048, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Lexar", modelo: "NM760", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Gigabyte", modelo: "AORUS Gen4 7000s", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Seagate", modelo: "FireCuda 530", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "MSI", modelo: "SPATIUM M390", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "MSI", modelo: "SPATIUM M470", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Corsair", modelo: "MP600 CORE", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Corsair", modelo: "MP600 PRO", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Sabrent", modelo: "Rocket Q4", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Sabrent", modelo: "Rocket 4 Plus", capacidad: 2000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Kingston", modelo: "KC3000", capacidad: 4096, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "870 QVO", capacidad: 4096, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Samsung", modelo: "990 PRO", capacidad: 4096, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Western Digital", modelo: "Black SN850X", capacidad: 4000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "MX500", capacidad: 4000, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Crucial", modelo: "P3 Plus", capacidad: 4000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "P5 Plus", capacidad: 4000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "ADATA", modelo: "XPG SX8200 Pro", capacidad: 4096, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "PNY", modelo: "CS2140", capacidad: 4000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Team Group", modelo: "MP44L", capacidad: 4000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Seagate", modelo: "FireCuda 530", capacidad: 4000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "MSI", modelo: "SPATIUM M480", capacidad: 4000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Corsair", modelo: "MP600 PRO", capacidad: 4000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Sabrent", modelo: "Rocket Q4", capacidad: 4000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Samsung", modelo: "870 QVO", capacidad: 8192, tipo: "SATA", factor_forma: "2.5\"" },
      { marca: "Western Digital", modelo: "Black SN850X", capacidad: 8000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Crucial", modelo: "P3 Plus", capacidad: 8000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Seagate", modelo: "FireCuda 530", capacidad: 8000, tipo: "NVMe", factor_forma: "M.2" },
      { marca: "Corsair", modelo: "MP600 PRO", capacidad: 8000, tipo: "NVMe", factor_forma: "M.2" }
    ]

    ssd_por_marca = ssd_list.group_by { |item| item[:marca] }
    ssd_modelos = ssd_por_marca.transform_values do |items|
      items.map do |item|
        nombre = "#{item[:marca]} #{item[:modelo]} #{item[:capacidad]}GB"
        descripcion = "#{item[:capacidad]}GB #{item[:tipo]} (#{item[:factor_forma]})."
        { nombre: nombre, descripcion: descripcion }
      end
    end

    # Lista de memorias RAM por marca, capacidad y velocidad (Memoria RAM)
    ram_list = [
      { marca: "Kingston", modelo: "ValueRAM", capacidad: 4, velocidad: 1600, tipo: "DDR3", formato: "DIMM" },
      { marca: "Kingston", modelo: "ValueRAM", capacidad: 4, velocidad: 2666, tipo: "DDR4", formato: "DIMM" },
      { marca: "Corsair", modelo: "Value Select", capacidad: 4, velocidad: 1600, tipo: "DDR3", formato: "DIMM" },
      { marca: "Corsair", modelo: "Value Select", capacidad: 4, velocidad: 2666, tipo: "DDR4", formato: "DIMM" },
      { marca: "Crucial", modelo: "CT4G4DFS8266", capacidad: 4, velocidad: 2666, tipo: "DDR4", formato: "DIMM" },
      { marca: "Kingston", modelo: "HyperX Fury", capacidad: 4, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "ADATA", modelo: "Premier", capacidad: 4, velocidad: 2400, tipo: "DDR4", formato: "DIMM" },
      { marca: "Team Group", modelo: "Elite", capacidad: 4, velocidad: 2666, tipo: "DDR4", formato: "DIMM" },
      { marca: "Patriot", modelo: "Signature Line", capacidad: 4, velocidad: 2666, tipo: "DDR4", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Ripjaws V", capacidad: 4, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },

      { marca: "Kingston", modelo: "ValueRAM", capacidad: 8, velocidad: 2666, tipo: "DDR4", formato: "DIMM" },
      { marca: "Kingston", modelo: "FURY Beast", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "Kingston", modelo: "FURY Renegade", capacidad: 8, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "Corsair", modelo: "Vengeance LPX", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "Corsair", modelo: "Vengeance RGB Pro", capacidad: 8, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "Corsair", modelo: "Dominator Platinum", capacidad: 8, velocidad: 4000, tipo: "DDR4", formato: "DIMM" },
      { marca: "Crucial", modelo: "Ballistix", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "Crucial", modelo: "Ballistix MAX", capacidad: 8, velocidad: 4400, tipo: "DDR4", formato: "DIMM" },
      { marca: "ADATA", modelo: "XPG GAMMIX D10", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "ADATA", modelo: "XPG SPECTRIX D60G", capacidad: 8, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Ripjaws V", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Trident Z RGB", capacidad: 8, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Trident Z Neo", capacidad: 8, velocidad: 3800, tipo: "DDR4", formato: "DIMM" },
      { marca: "Team Group", modelo: "T-Force Vulcan Z", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "Team Group", modelo: "T-Force Delta RGB", capacidad: 8, velocidad: 3600, tipo: "DDR4", 
formato: "DIMM" },
      { marca: "Patriot", modelo: "Viper Steel", capacidad: 8, velocidad: 4400, tipo: "DDR4", formato: "DIMM" },
      { marca: "Patriot", modelo: "Viper RGB", capacidad: 8, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "PNY", modelo: "XLR8 Gaming", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "GeIL", modelo: "Evo Potenza", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "Silicon Power", modelo: "Gaming Series", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },

      { marca: "Kingston", modelo: "FURY Beast", capacidad: 16, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "Kingston", modelo: "FURY Beast", capacidad: 16, velocidad: 5200, tipo: "DDR5", formato: "DIMM" },
      { marca: "Kingston", modelo: "FURY Renegade", capacidad: 16, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "Kingston", modelo: "FURY Renegade", capacidad: 16, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "Corsair", modelo: "Vengeance LPX", capacidad: 16, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "Corsair", modelo: "Vengeance", capacidad: 16, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "Corsair", modelo: "Vengeance RGB Pro", capacidad: 16, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "Corsair", modelo: "Vengeance RGB", capacidad: 16, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "Corsair", modelo: "Dominator Platinum RGB", capacidad: 16, velocidad: 6200, tipo: "DDR5", 
formato: "DIMM" },
      { marca: "Crucial", modelo: "Ballistix", capacidad: 16, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "Crucial", modelo: "Pro", capacidad: 16, velocidad: 4800, tipo: "DDR5", formato: "DIMM" },
      { marca: "ADATA", modelo: "XPG GAMMIX D20", capacidad: 16, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "ADATA", modelo: "XPG LANCER", capacidad: 16, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Ripjaws V", capacidad: 16, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Ripjaws S5", capacidad: 16, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Trident Z RGB", capacidad: 16, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Trident Z5 RGB", capacidad: 16, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Trident Z5 Neo", capacidad: 16, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "Team Group", modelo: "T-Force Vulcan Z", capacidad: 16, velocidad: 3600, tipo: "DDR4", 
formato: "DIMM" },
      { marca: "Team Group", modelo: "T-Force Delta RGB", capacidad: 16, velocidad: 6000, tipo: "DDR5", 
formato: "DIMM" },
      { marca: "Patriot", modelo: "Viper Steel", capacidad: 16, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "Patriot", modelo: "Viper Venom", capacidad: 16, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "PNY", modelo: "XLR8 Gaming", capacidad: 16, velocidad: 3200, tipo: "DDR4", formato: "DIMM" },
      { marca: "PNY", modelo: "Performance", capacidad: 16, velocidad: 4800, tipo: "DDR5", formato: "DIMM" },
      { marca: "GeIL", modelo: "ORION RGB", capacidad: 16, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "Silicon Power", modelo: "XPOWER Zenith", capacidad: 16, velocidad: 3200, tipo: "DDR4", 
formato: "DIMM" },
      { marca: "Silicon Power", modelo: "XPOWER Gaming", capacidad: 16, velocidad: 5600, tipo: "DDR5", 
formato: "DIMM" },
      { marca: "OLOy", modelo: "WarHawk RGB", capacidad: 16, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "OLOy", modelo: "Blade RGB", capacidad: 16, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },

      { marca: "Kingston", modelo: "FURY Beast", capacidad: 32, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "Kingston", modelo: "FURY Beast", capacidad: 32, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "Kingston", modelo: "FURY Renegade", capacidad: 32, velocidad: 6400, tipo: "DDR5", formato: "DIMM" },
      { marca: "Corsair", modelo: "Vengeance LPX", capacidad: 32, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "Corsair", modelo: "Vengeance", capacidad: 32, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "Corsair", modelo: "Vengeance RGB", capacidad: 32, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "Corsair", modelo: "Dominator Titanium", capacidad: 32, velocidad: 7200, tipo: "DDR5", formato: "DIMM" },
      { marca: "Crucial", modelo: "Pro", capacidad: 32, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "ADATA", modelo: "XPG LANCER", capacidad: 32, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "ADATA", modelo: "XPG CASTER", capacidad: 32, velocidad: 6400, tipo: "DDR5", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Ripjaws V", capacidad: 32, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Ripjaws S5", capacidad: 32, velocidad: 6400, tipo: "DDR5", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Trident Z5 RGB", capacidad: 32, velocidad: 6400, tipo: "DDR5", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Trident Z5 Neo", capacidad: 32, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "Team Group", modelo: "T-Force Vulcan", capacidad: 32, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "Team Group", modelo: "T-Force Delta RGB", capacidad: 32, velocidad: 6400, tipo: "DDR5", 
formato: "DIMM" },
      { marca: "Patriot", modelo: "Viper Venom", capacidad: 32, velocidad: 6400, tipo: "DDR5", formato: "DIMM" },
      { marca: "Patriot", modelo: "Viper Elite II", capacidad: 32, velocidad: 3600, tipo: "DDR4", formato: "DIMM" },
      { marca: "PNY", modelo: "XLR8 Gaming", capacidad: 32, velocidad: 6400, tipo: "DDR5", formato: "DIMM" },
      { marca: "GeIL", modelo: "ORION RGB", capacidad: 32, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "Silicon Power", modelo: "XPOWER Zenith", capacidad: 32, velocidad: 3600, tipo: "DDR4", 
formato: "DIMM" },
      { marca: "Silicon Power", modelo: "XPOWER Gaming", capacidad: 32, velocidad: 6000, tipo: "DDR5", 
formato: "DIMM" },
      { marca: "OLOy", modelo: "Blade", capacidad: 32, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "Mushkin", modelo: "Redline", capacidad: 32, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },

      { marca: "Kingston", modelo: "FURY Beast", capacidad: 64, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "Kingston", modelo: "Server Premier", capacidad: 64, velocidad: 4800, tipo: "DDR5", formato: "ECC" },
      { marca: "Corsair", modelo: "Vengeance", capacidad: 64, velocidad: 5200, tipo: "DDR5", formato: "DIMM" },
      { marca: "Corsair", modelo: "Dominator Platinum", capacidad: 64, velocidad: 6200, tipo: "DDR5", formato: "DIMM" },
      { marca: "Crucial", modelo: "Pro", capacidad: 64, velocidad: 4800, tipo: "DDR5", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Ripjaws S5", capacidad: 64, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Trident Z5 RGB", capacidad: 64, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "Team Group", modelo: "T-Force Vulcan", capacidad: 64, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "Patriot", modelo: "Viper Venom", capacidad: 64, velocidad: 6000, tipo: "DDR5", formato: "DIMM" },
      { marca: "ADATA", modelo: "XPG LANCER", capacidad: 64, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "Silicon Power", modelo: "XPOWER Gaming", capacidad: 64, velocidad: 5600, tipo: "DDR5", 
formato: "DIMM" },

      { marca: "Kingston", modelo: "Server Premier", capacidad: 128, velocidad: 4800, tipo: "DDR5", formato: "ECC" },
      { marca: "Corsair", modelo: "Vengeance", capacidad: 128, velocidad: 5200, tipo: "DDR5", formato: "DIMM" },
      { marca: "Crucial", modelo: "Pro", capacidad: 128, velocidad: 4800, tipo: "DDR5", formato: "DIMM" },
      { marca: "G.Skill", modelo: "Ripjaws S5", capacidad: 128, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },
      { marca: "Team Group", modelo: "Elite Plus", capacidad: 128, velocidad: 5600, tipo: "DDR5", formato: "DIMM" },

      { marca: "Kingston", modelo: "KVR", capacidad: 4, velocidad: 2666, tipo: "DDR4", formato: "SODIMM" },
      { marca: "Kingston", modelo: "FURY Impact", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "Kingston", modelo: "FURY Impact", capacidad: 16, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "Kingston", modelo: "FURY Impact", capacidad: 16, velocidad: 5600, tipo: "DDR5", formato: "SODIMM" },
      { marca: "Corsair", modelo: "Vengeance SODIMM", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "Corsair", modelo: "Vengeance SODIMM", capacidad: 16, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "Corsair", modelo: "Vengeance SODIMM", capacidad: 32, velocidad: 4800, tipo: "DDR5", formato: "SODIMM" },
      { marca: "Crucial", modelo: "SODIMM", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "Crucial", modelo: "SODIMM", capacidad: 16, velocidad: 5600, tipo: "DDR5", formato: "SODIMM" },
      { marca: "Crucial", modelo: "SODIMM", capacidad: 32, velocidad: 5600, tipo: "DDR5", formato: "SODIMM" },
      { marca: "G.Skill", modelo: "Ripjaws SODIMM", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "G.Skill", modelo: "Ripjaws SODIMM", capacidad: 16, velocidad: 6400, tipo: "DDR5", formato: "SODIMM" },
      { marca: "ADATA", modelo: "Premier", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "ADATA", modelo: "XPG LANCER", capacidad: 16, velocidad: 4800, tipo: "DDR5", formato: "SODIMM" },
      { marca: "Patriot", modelo: "Signature Line", capacidad: 8, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "Patriot", modelo: "Signature Line", capacidad: 16, velocidad: 4800, tipo: "DDR5", formato: "SODIMM" },
      { marca: "Team Group", modelo: "Elite SODIMM", capacidad: 16, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "Silicon Power", modelo: "SODIMM", capacidad: 16, velocidad: 3200, tipo: "DDR4", formato: "SODIMM" },
      { marca: "Silicon Power", modelo: "SODIMM", capacidad: 32, velocidad: 4800, tipo: "DDR5", formato: "SODIMM" }
    ]

    ram_por_marca = ram_list.group_by { |item| item[:marca] }
    ram_modelos = ram_por_marca.transform_values do |items|
      items.map do |item|
        nombre = "#{item[:marca]} #{item[:modelo]} #{item[:capacidad]}GB #{item[:velocidad]}MHz"
        descripcion = "#{item[:capacidad]}GB #{item[:tipo]} #{item[:velocidad]}MHz (#{item[:formato]})."
        { nombre: nombre, descripcion: descripcion }
      end
    end

    # Lista de placas madre por marca, socket y chipset
    motherboard_list = [
      { marca: "ASUS", modelo: "PRIME B250M-A", socket: "LGA 1151", chipset: "B250", formato: "Micro-ATX", 
generacion: "6th/7th Gen" },
      { marca: "ASUS", modelo: "ROG STRIX Z370-E", socket: "LGA 1151", chipset: "Z370", formato: "ATX", 
generacion: "8th/9th Gen" },
      { marca: "ASUS", modelo: "TUF Z390-PLUS", socket: "LGA 1151", chipset: "Z390", formato: "ATX", 
generacion: "8th/9th Gen" },
      { marca: "MSI", modelo: "B360M BAZOOKA", socket: "LGA 1151", chipset: "B360", formato: "Micro-ATX", 
generacion: "8th Gen" },
      { marca: "MSI", modelo: "Z390-A PRO", socket: "LGA 1151", chipset: "Z390", formato: "ATX", 
generacion: "9th Gen" },
      { marca: "Gigabyte", modelo: "Z370 AORUS ULTRA GAMING", socket: "LGA 1151", chipset: "Z370", formato: "ATX", 
generacion: "8th Gen" },
      { marca: "Gigabyte", modelo: "B365M DS3H", socket: "LGA 1151", chipset: "B365", formato: "Micro-ATX", 
generacion: "8th/9th Gen" },
      { marca: "ASRock", modelo: "B250M PRO4", socket: "LGA 1151", chipset: "B250", formato: "Micro-ATX", 
generacion: "6th/7th Gen" },
      { marca: "ASRock", modelo: "Z390 Pro4", socket: "LGA 1151", chipset: "Z390", formato: "ATX", 
generacion: "9th Gen" },
      { marca: "EVGA", modelo: "Z390 FTW", socket: "LGA 1151", chipset: "Z390", formato: "ATX", generacion: "9th Gen" },
      { marca: "ASUS", modelo: "PRIME H410M-E", socket: "LGA 1200", chipset: "H410", formato: "Micro-ATX", 
generacion: "10th Gen" },
      { marca: "ASUS", modelo: "TUF GAMING B460-PLUS", socket: "LGA 1200", chipset: "B460", formato: "ATX", 
generacion: "10th Gen" },
      { marca: "ASUS", modelo: "ROG STRIX Z490-E", socket: "LGA 1200", chipset: "Z490", formato: "ATX", 
generacion: "10th/11th Gen" },
      { marca: "ASUS", modelo: "ROG MAXIMUS XIII HERO", socket: "LGA 1200", chipset: "Z590", formato: "ATX", 
generacion: "10th/11th Gen" },
      { marca: "MSI", modelo: "B460M BAZOOKA", socket: "LGA 1200", chipset: "B460", formato: "Micro-ATX", 
generacion: "10th Gen" },
      { marca: "MSI", modelo: "MPG Z490 GAMING PLUS", socket: "LGA 1200", chipset: "Z490", formato: "ATX", 
generacion: "10th/11th Gen" },
      { marca: "MSI", modelo: "MAG B560 TOMAHAWK", socket: "LGA 1200", chipset: "B560", formato: "ATX", 
generacion: "10th/11th Gen" },
      { marca: "Gigabyte", modelo: "B460M DS3H", socket: "LGA 1200", chipset: "B460", formato: "Micro-ATX", 
generacion: "10th Gen" },
      { marca: "Gigabyte", modelo: "Z490 AORUS ELITE", socket: "LGA 1200", chipset: "Z490", formato: "ATX", 
generacion: "10th/11th Gen" },
      { marca: "Gigabyte", modelo: "Z590 AORUS MASTER", socket: "LGA 1200", chipset: "Z590", formato: "ATX", 
generacion: "10th/11th Gen" },
      { marca: "ASRock", modelo: "B460M PRO4", socket: "LGA 1200", chipset: "B460", formato: "Micro-ATX", 
generacion: "10th Gen" },
      { marca: "ASRock", modelo: "Z590 Steel Legend", socket: "LGA 1200", chipset: "Z590", formato: "ATX", 
generacion: "10th/11th Gen" },
      { marca: "ASUS", modelo: "PRIME H610M-A", socket: "LGA 1700", chipset: "H610", formato: "Micro-ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "ASUS", modelo: "TUF GAMING B660-PLUS", socket: "LGA 1700", chipset: "B660", formato: "ATX", 
generacion: "12th/13th Gen" },
      { marca: "ASUS", modelo: "TUF GAMING B760-PLUS", socket: "LGA 1700", chipset: "B760", formato: "ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "ASUS", modelo: "ROG STRIX Z690-E", socket: "LGA 1700", chipset: "Z690", formato: "ATX", 
generacion: "12th/13th Gen" },
      { marca: "ASUS", modelo: "ROG STRIX Z790-E", socket: "LGA 1700", chipset: "Z790", formato: "ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "ASUS", modelo: "ROG MAXIMUS Z790 HERO", socket: "LGA 1700", chipset: "Z790", formato: "ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "MSI", modelo: "PRO B660M-A", socket: "LGA 1700", chipset: "B660", formato: "Micro-ATX", 
generacion: "12th/13th Gen" },
      { marca: "MSI", modelo: "PRO B760M-A", socket: "LGA 1700", chipset: "B760", formato: "Micro-ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "MSI", modelo: "MAG B660 TOMAHAWK", socket: "LGA 1700", chipset: "B660", formato: "ATX", 
generacion: "12th/13th Gen" },
      { marca: "MSI", modelo: "MAG B760 TOMAHAWK", socket: "LGA 1700", chipset: "B760", formato: "ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "MSI", modelo: "MPG Z690 CARBON WIFI", socket: "LGA 1700", chipset: "Z690", formato: "ATX", 
generacion: "12th/13th Gen" },
      { marca: "MSI", modelo: "MPG Z790 CARBON WIFI", socket: "LGA 1700", chipset: "Z790", formato: "ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "Gigabyte", modelo: "B660M DS3H", socket: "LGA 1700", chipset: "B660", formato: "Micro-ATX", 
generacion: "12th/13th Gen" },
      { marca: "Gigabyte", modelo: "B760M DS3H", socket: "LGA 1700", chipset: "B760", formato: "Micro-ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "Gigabyte", modelo: "Z690 AORUS ELITE", socket: "LGA 1700", chipset: "Z690", formato: "ATX", 
generacion: "12th/13th Gen" },
      { marca: "Gigabyte", modelo: "Z790 AORUS ELITE", socket: "LGA 1700", chipset: "Z790", formato: "ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "Gigabyte", modelo: "Z790 AORUS MASTER", socket: "LGA 1700", chipset: "Z790", formato: "ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "ASRock", modelo: "B660M PRO RS", socket: "LGA 1700", chipset: "B660", formato: "Micro-ATX", 
generacion: "12th/13th Gen" },
      { marca: "ASRock", modelo: "B760M STEEL LEGEND", socket: "LGA 1700", chipset: "B760", formato: "Micro-ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "ASRock", modelo: "Z790 PG LIGHTNING", socket: "LGA 1700", chipset: "Z790", formato: "ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "ASRock", modelo: "Z790 TAICHI", socket: "LGA 1700", chipset: "Z790", formato: "ATX", 
generacion: "12th/13th/14th Gen" },
      { marca: "Biostar", modelo: "B660MX-E PRO", socket: "LGA 1700", chipset: "B660", formato: "ATX", 
generacion: "12th/13th Gen" },
      { marca: "ASUS", modelo: "PRIME Z890-P", socket: "LGA 1851", chipset: "Z890", formato: "ATX", 
generacion: "Core Ultra 200" },
      { marca: "ASUS", modelo: "ROG STRIX Z890-E", socket: "LGA 1851", chipset: "Z890", formato: "ATX", 
generacion: "Core Ultra 200" },
      { marca: "ASUS", modelo: "ROG MAXIMUS Z890 HERO", socket: "LGA 1851", chipset: "Z890", formato: "ATX", 
generacion: "Core Ultra 200" },
      { marca: "MSI", modelo: "Z890 MPG CARBON WIFI", socket: "LGA 1851", chipset: "Z890", formato: "ATX", 
generacion: "Core Ultra 200" },
      { marca: "MSI", modelo: "Z890 PRO", socket: "LGA 1851", chipset: "Z890", formato: "ATX", 
generacion: "Core Ultra 200" },
      { marca: "Gigabyte", modelo: "Z890 AORUS ELITE", socket: "LGA 1851", chipset: "Z890", formato: "ATX", 
generacion: "Core Ultra 200" },
      { marca: "Gigabyte", modelo: "Z890 AORUS MASTER", socket: "LGA 1851", chipset: "Z890", formato: "ATX", 
generacion: "Core Ultra 200" },
      { marca: "ASRock", modelo: "Z890 TAICHI", socket: "LGA 1851", chipset: "Z890", formato: "ATX", 
generacion: "Core Ultra 200" },
      { marca: "ASUS", modelo: "PRIME A320M-K", socket: "AM4", chipset: "A320", formato: "Micro-ATX", 
generacion: "Ryzen 1000-3000" },
      { marca: "ASUS", modelo: "PRIME B450M-A", socket: "AM4", chipset: "B450", formato: "Micro-ATX", 
generacion: "Ryzen 1000-5000" },
      { marca: "ASUS", modelo: "TUF B450-PLUS", socket: "AM4", chipset: "B450", formato: "ATX", 
generacion: "Ryzen 1000-5000" },
      { marca: "ASUS", modelo: "ROG STRIX B450-F", socket: "AM4", chipset: "B450", formato: "ATX", 
generacion: "Ryzen 1000-5000" },
      { marca: "ASUS", modelo: "TUF B550-PLUS", socket: "AM4", chipset: "B550", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "ASUS", modelo: "ROG STRIX B550-E", socket: "AM4", chipset: "B550", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "ASUS", modelo: "PRIME X570-P", socket: "AM4", chipset: "X570", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "ASUS", modelo: "ROG CROSSHAIR VIII HERO", socket: "AM4", chipset: "X570", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "MSI", modelo: "B450M BAZOOKA", socket: "AM4", chipset: "B450", formato: "Micro-ATX", 
generacion: "Ryzen 1000-5000" },
      { marca: "MSI", modelo: "B450 TOMAHAWK MAX", socket: "AM4", chipset: "B450", formato: "ATX", 
generacion: "Ryzen 1000-5000" },
      { marca: "MSI", modelo: "MAG B550M MORTAR", socket: "AM4", chipset: "B550", formato: "Micro-ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "MSI", modelo: "MAG B550 TOMAHAWK", socket: "AM4", chipset: "B550", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "MSI", modelo: "MPG X570 GAMING PLUS", socket: "AM4", chipset: "X570", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "MSI", modelo: "MEG X570 ACE", socket: "AM4", chipset: "X570", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "Gigabyte", modelo: "B450M DS3H", socket: "AM4", chipset: "B450", formato: "Micro-ATX", 
generacion: "Ryzen 1000-5000" },
      { marca: "Gigabyte", modelo: "B450 AORUS M", socket: "AM4", chipset: "B450", formato: "Micro-ATX", 
generacion: "Ryzen 1000-5000" },
      { marca: "Gigabyte", modelo: "B550M AORUS ELITE", socket: "AM4", chipset: "B550", formato: "Micro-ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "Gigabyte", modelo: "X570 AORUS ELITE", socket: "AM4", chipset: "X570", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "Gigabyte", modelo: "X570 AORUS MASTER", socket: "AM4", chipset: "X570", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "ASRock", modelo: "B450M PRO4", socket: "AM4", chipset: "B450", formato: "Micro-ATX", 
generacion: "Ryzen 1000-5000" },
      { marca: "ASRock", modelo: "B550M PRO4", socket: "AM4", chipset: "B550", formato: "Micro-ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "ASRock", modelo: "X570 TAICHI", socket: "AM4", chipset: "X570", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "ASRock", modelo: "X570 STEEL LEGEND", socket: "AM4", chipset: "X570", formato: "ATX", 
generacion: "Ryzen 3000-5000" },
      { marca: "Biostar", modelo: "B450MH", socket: "AM4", chipset: "B450", formato: "Micro-ATX", 
generacion: "Ryzen 1000-5000" },
      { marca: "ASUS", modelo: "PRIME B650M-A", socket: "AM5", chipset: "B650", formato: "Micro-ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASUS", modelo: "TUF GAMING B650-PLUS", socket: "AM5", chipset: "B650", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASUS", modelo: "ROG STRIX B650-A", socket: "AM5", chipset: "B650", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASUS", modelo: "PRIME X670-P", socket: "AM5", chipset: "X670", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASUS", modelo: "ROG STRIX X670E-E", socket: "AM5", chipset: "X670E", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASUS", modelo: "ROG CROSSHAIR X670E HERO", socket: "AM5", chipset: "X670E", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "MSI", modelo: "PRO B650M-A", socket: "AM5", chipset: "B650", formato: "Micro-ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "MSI", modelo: "MAG B650 TOMAHAWK", socket: "AM5", chipset: "B650", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "MSI", modelo: "MPG B650 CARBON", socket: "AM5", chipset: "B650", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "MSI", modelo: "PRO X670-P", socket: "AM5", chipset: "X670", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "MSI", modelo: "MEG X670E ACE", socket: "AM5", chipset: "X670E", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "Gigabyte", modelo: "B650M DS3H", socket: "AM5", chipset: "B650", formato: "Micro-ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "Gigabyte", modelo: "B650 AORUS ELITE", socket: "AM5", chipset: "B650", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "Gigabyte", modelo: "X670 AORUS ELITE", socket: "AM5", chipset: "X670", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "Gigabyte", modelo: "X670E AORUS MASTER", socket: "AM5", chipset: "X670E", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASRock", modelo: "B650M PRO RS", socket: "AM5", chipset: "B650", formato: "Micro-ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASRock", modelo: "B650E TAICHI", socket: "AM5", chipset: "B650E", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASRock", modelo: "X670E TAICHI", socket: "AM5", chipset: "X670E", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASRock", modelo: "X670E STEEL LEGEND", socket: "AM5", chipset: "X670E", formato: "ATX", 
generacion: "Ryzen 7000/9000" },
      { marca: "ASUS", modelo: "ROG ZENITH EXTREME", socket: "TR4", chipset: "X399", formato: "E-ATX", 
generacion: "Threadripper 1000/2000" },
      { marca: "ASUS", modelo: "PRIME TRX40-PRO", socket: "sTRX4", chipset: "TRX40", formato: "ATX", 
generacion: "Threadripper 3000" },
      { marca: "MSI", modelo: "TRX40 PRO 10G", socket: "sTRX4", chipset: "TRX40", formato: "ATX", 
generacion: "Threadripper 3000" },
      { marca: "Gigabyte", modelo: "TRX40 AORUS MASTER", socket: "sTRX4", chipset: "TRX40", formato: "E-ATX", 
generacion: "Threadripper 3000" },
      { marca: "ASRock", modelo: "TRX40 TAICHI", socket: "sTRX4", chipset: "TRX40", formato: "ATX", 
generacion: "Threadripper 3000" },
      { marca: "ASUS", modelo: "PRO WS TRX50-SAGE", socket: "sTR5", chipset: "TRX50", formato: "CEB", 
generacion: "Threadripper 7000" },
      { marca: "Gigabyte", modelo: "TRX50 AERO D", socket: "sTR5", chipset: "TRX50", formato: "E-ATX", 
generacion: "Threadripper 7000" },
      { marca: "ASUS", modelo: "PRIME X299-A", socket: "LGA 2066", chipset: "X299", formato: "ATX", 
generacion: "Core X i7/i9" },
      { marca: "MSI", modelo: "X299 SLI PLUS", socket: "LGA 2066", chipset: "X299", formato: "ATX", 
generacion: "Core X i7/i9" },
      { marca: "Gigabyte", modelo: "X299 AORUS ULTRA", socket: "LGA 2066", chipset: "X299", formato: "ATX", 
generacion: "Core X i7/i9" },
      { marca: "ASRock", modelo: "X299 TAICHI", socket: "LGA 2066", chipset: "X299", formato: "ATX", 
generacion: "Core X i7/i9" },
      { marca: "EVGA", modelo: "X299 DARK", socket: "LGA 2066", chipset: "X299", formato: "E-ATX", 
generacion: "Core X i7/i9" },
      { marca: "ASUS", modelo: "ROG STRIX B550-I", socket: "AM4", chipset: "B550", formato: "Mini-ITX", 
generacion: "Ryzen 3000-5000" },
      { marca: "ASUS", modelo: "ROG STRIX B760-I", socket: "LGA 1700", chipset: "B760", formato: "Mini-ITX", 
generacion: "12th/13th/14th Gen" },
      { marca: "MSI", modelo: "MPG B550I GAMING EDGE", socket: "AM4", chipset: "B550", formato: "Mini-ITX", 
generacion: "Ryzen 3000-5000" },
      { marca: "MSI", modelo: "MPG B760I EDGE", socket: "LGA 1700", chipset: "B760", formato: "Mini-ITX", 
generacion: "12th/13th/14th Gen" },
      { marca: "Gigabyte", modelo: "B550I AORUS PRO", socket: "AM4", chipset: "B550", formato: "Mini-ITX", 
generacion: "Ryzen 3000-5000" },
      { marca: "Gigabyte", modelo: "Z790I AORUS ULTRA", socket: "LGA 1700", chipset: "Z790", formato: "Mini-ITX", 
generacion: "12th/13th/14th Gen" },
      { marca: "ASRock", modelo: "B550M-ITX/ac", socket: "AM4", chipset: "B550", formato: "Mini-ITX", 
generacion: "Ryzen 3000-5000" },
      { marca: "ASRock", modelo: "Z790M-ITX", socket: "LGA 1700", chipset: "Z790", formato: "Mini-ITX", 
generacion: "12th/13th/14th Gen" },
      { marca: "ASUS", modelo: "ROG STRIX X670E-I", socket: "AM5", chipset: "X670E", formato: "Mini-ITX", 
generacion: "Ryzen 7000/9000" }
    ]

    motherboard_por_marca = motherboard_list.group_by { |item| item[:marca] }
    motherboard_modelos = motherboard_por_marca.transform_values do |items|
      items.map do |item|
        nombre = "#{item[:marca]} #{item[:modelo]}"
        descripcion = "Socket #{item[:socket]}, chipset #{item[:chipset]}, #{item[:formato]} (#{item[:generacion]})."
        { nombre: nombre, descripcion: descripcion }
      end
    end

    perifericos_marcas = [
      "Logitech", "Razer", "Corsair", "SteelSeries", "HyperX", "Redragon", "Cooler Master", "ASUS ROG",
      "MSI", "Gigabyte AORUS", "Alienware", "HP", "Dell", "Lenovo", "Microsoft", "Apple", "Samsung",
      "Sony", "Plantronics", "JBL", "Bose", "Sennheiser", "Audio-Technica", "Kingston", "Trust", "Genius",
      "Nacon", "Thrustmaster", "Hori", "Mad Catz", "Epicgear", "Func", "Mionix", "Zowie", "Bloody",
      "A4Tech", "Cougar", "Thermaltake", "Patriot", "EVGA", "Roccat", "Ducky", "Keychron", "Varmilo",
      "Leopold", "Filco", "Das Keyboard", "Anne Pro", "Glorious", "Mountain", "Endgame Gear", "Pulsar",
      "Lamzu", "Ninjutso", "Vaxee", "Xtrfy", "Logitech G"
    ]

    monitores_marcas = [
      "Samsung", "LG", "Dell", "ASUS", "MSI", "Acer", "BenQ", "ViewSonic", "Gigabyte", "AOC", "HP",
      "Lenovo", "Philips", "Apple", "Alienware", "Razer", "Corsair", "Cooler Master", "Sceptre", "Viotek",
      "Pixio", "Elecrow", "Eyoyo", "Uperfect", "Arzopa", "Innocn", "Koorui", "Prism+", "Xiaomi", "Huawei",
      "Honor", "Realme", "OnePlus", "Google", "AOPEN", "AG Neovo", "Eizo", "NEC", "Iiyama", "Fujitsu",
      "Gateway", "Panasonic", "Toshiba", "Sharp", "Hitachi", "Sony", "JVC", "NZXT", "EVGA"
    ]

    gabinetes_marcas = [
      "Corsair", "NZXT", "Cooler Master", "Lian Li", "Fractal Design", "Thermaltake", "Phanteks", "be quiet!",
      "SilverStone", "Antec", "Deepcool", "Cougar", "Rosewill", "Sharkoon", "Zalman", "BitFenix", "In Win",
      "Aerocool", "Raidmax", "DIYPC", "Montech", "DarkFlash", "GameMax", "Metallic Gear", "HYTE", "SAMA",
      "Jonsbo", "Coolman", "Segotep", "Kolink", "LC Power", "Inter-Tech", "Chieftec", "Chenbro", "Supermicro",
      "Dell", "HP", "Lenovo", "Apple", "ASUS ROG", "MSI", "Gigabyte AORUS", "EVGA", "XPG (ADATA)", "Evolv",
      "O11 Dynamic (Lian Li)", "H Series (NZXT)", "Meshify (Fractal)", "Pop (Fractal)", "Torrent (Fractal)",
      "Airflow (Cooler Master)", "MasterBox (Cooler Master)", "H500 (Cooler Master)", "Nexus (Thermaltake)",
      "View (Thermaltake)", "Eclipse (Phanteks)", "P Series (Phanteks)", "Evolv (Phanteks)", "Define (Fractal)",
      "Focus (Fractal)", "Node (Fractal)"
    ]

    disipadores_marcas = [
      "Noctua", "Corsair", "Cooler Master", "NZXT", "be quiet!", "Arctic", "Thermaltake", "Deepcool",
      "SilverStone", "Phanteks", "Lian Li", "MSI", "ASUS ROG", "Gigabyte AORUS", "EVGA", "ID-Cooling", "Scythe",
      "Thermalright", "Alpenfohn", "Zalman", "Antec", "Cougar", "Fractal Design", "IceGiant", "Cooltek",
      "Raijintek", "Enermax", "LEPA", "Xigmatek", "Aerocool", "GameMax", "Montech", "Jonsbo", "Silver Monkey",
      "Aresgame", "Vetroo", "Snowman", "PC Cooler", "DEEPCOOL", "Cryorig", "Prolimatech"
    ]

    marcas_a_modelos_genericos = lambda do |marcas, categoria|
      marcas.uniq.to_h do |marca|
        [
          marca,
          [
            {
              nombre: "#{marca} #{categoria}",
              descripcion: "Producto de #{categoria.downcase} marca #{marca}."
            }
          ]
        ]
      end
    end

    perifericos_modelos = marcas_a_modelos_genericos.call(perifericos_marcas, "Periferico")
    monitores_modelos = marcas_a_modelos_genericos.call(monitores_marcas, "Monitor")
    gabinetes_modelos = marcas_a_modelos_genericos.call(gabinetes_marcas, "Gabinete")
    disipadores_modelos = marcas_a_modelos_genericos.call(disipadores_marcas, "Disipador")

    @catalogo_modelos = {
      "CPU" => {
        "Intel" => intel_cpu_modelos,
        "AMD" => amd_cpu_modelos
      },
      "GPU" => {
        "NVIDIA" => nvidia_modelos,
        "AMD" => amd_modelos
      },
      "Fuente de poder" => psu_modelos,
      "Almacenamiento" => ssd_modelos,
      "Memoria RAM" => ram_modelos,
      "Placa madre" => motherboard_modelos,
      "Gabinete" => gabinetes_modelos,
      "Perifericos" => perifericos_modelos,
      "Monitor" => monitores_modelos,
      "Disipador" => disipadores_modelos
    }
    @categorias_form = @catalogo_modelos.keys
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
      :imagen
    )
  end
end
