# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb






######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA
######### ojo q la lista larguisima de juegos, productos, etc fue hecha por IA

# más adelante se implementarán poblaciones masivas para cada tabla, en lo posible







puts "Seedeando"

ActiveRecord::Base.transaction do
  # ROLES -----------------------------------------------------
  roles = %w[administrador vendedor cliente]
  roles.each { |nombre| Role.find_or_create_by!(nombre_rol: nombre) }

  rol_admin = Role.find_by!(nombre_rol: "administrador")
  rol_vendedor = Role.find_by!(nombre_rol: "vendedor")
  rol_cliente = Role.find_by!(nombre_rol: "cliente")

  # PERSONAS BASE PREDEFINIDAS PARA PRUEBAS ---------------------------------
  personas_data = [
    {
      email: "admin@ucdigital.cl",
      correo_electronico: "admin@ucdigital.cl",
      username: "admin_uc",
      nombres: "Camila",
      apellidos: "Rojas",
      numero_telefonico: "+56911112222",
      direccion: "Av. Alameda 100, Santiago",
      rut: "12345678-5",
      estado_vendedor: "no_vendedor",
      password: "Admin12345!"
    },
    {
      email: "vendedor1@ucdigital.cl",
      correo_electronico: "vendedor1@ucdigital.cl",
      username: "vendedor_tech",
      nombres: "Diego",
      apellidos: "Soto",
      numero_telefonico: "+56922223333",
      direccion: "Providencia 123, Santiago",
      rut: "23456789-6",
      estado_vendedor: "habilitado",
      password: "Vendedor123!"
    },
    {
      email: "vendedor2@ucdigital.cl",
      correo_electronico: "vendedor2@ucdigital.cl",
      username: "pc_master",
      nombres: "Valentina",
      apellidos: "Mora",
      numero_telefonico: "+56933334444",
      direccion: "Concepcion Centro 456",
      rut: "34567890-7",
      estado_vendedor: "habilitado",
      password: "Vendedor123!"
    },
    {
      email: "cliente1@ucdigital.cl",
      correo_electronico: "cliente1@ucdigital.cl",
      username: "cliente_gamer",
      nombres: "Carlitos",
      apellidos: "Pechuga",
      numero_telefonico: "+56944445555",
      direccion: "Vina del Mar 789",
      rut: "45678901-8",
      estado_vendedor: "no_vendedor",
      password: "Cliente123!"
    },
    {
      email: "cliente2@ucdigital.cl",
      correo_electronico: "cliente2@ucdigital.cl",
      username: "compradora_pro",
      nombres: "Fernanda",
      apellidos: "Diaz",
      numero_telefonico: "+56955556666",
      direccion: "Temuco 101",
      rut: "56789012-9",
      estado_vendedor: "no_vendedor",
      password: "Cliente123!"
    },
    {
      email: "vendedor3@ucdigital.cl",
      correo_electronico: "vendedor3@ucdigital.cl",
      username: "hardware_guru",
      nombres: "Matias",
      apellidos: "Herrera",
      numero_telefonico: "+56966667777",
      direccion: "Las Condes 888, Santiago",
      rut: "67890123-0",
      estado_vendedor: "habilitado",
      password: "Vendedor123!"
    },
    {
      email: "vendedor4@ucdigital.cl",
      correo_electronico: "vendedor4@ucdigital.cl",
      username: "punto_gamer",
      nombres: "Javiera",
      apellidos: "Pinto",
      numero_telefonico: "+56977778888",
      direccion: "Macul 555, Santiago",
      rut: "78901234-1",
      estado_vendedor: "habilitado",
      password: "Vendedor123!"
    },
    {
      email: "vendedor5@ucdigital.cl",
      correo_electronico: "vendedor5@ucdigital.cl",
      username: "tech_store_cl",
      nombres: "Andres",
      apellidos: "Silva",
      numero_telefonico: "+56988889999",
      direccion: "Valparaiso 222",
      rut: "89012345-2",
      estado_vendedor: "habilitado",
      password: "Vendedor123!"
    },
    {
      email: "vendedor6@ucdigital.cl",
      correo_electronico: "vendedor6@ucdigital.cl",
      username: "importaciones_pc",
      nombres: "Sofia",
      apellidos: "Cardenas",
      numero_telefonico: "+56999990000",
      direccion: "Santiago Centro 1010",
      rut: "90123456-3",
      estado_vendedor: "habilitado",
      password: "Vendedor123!"
    }
  ]

  personas = {}
  personas_data.each do |attrs|
    persona = Persona.find_or_initialize_by(email: attrs[:email])
    persona.assign_attributes(attrs)
    persona.save!
    personas[attrs[:username]] = persona
  end

  admin = personas["admin_uc"]
  vendedor1 = personas["vendedor_tech"]
  vendedor2 = personas["pc_master"]
  cliente1 = personas["cliente_gamer"]
  cliente2 = personas["compradora_pro"]
  vendedor3 = personas["hardware_guru"]
  vendedor4 = personas["punto_gamer"]
  vendedor5 = personas["tech_store_cl"]
  vendedor6 = personas["importaciones_pc"]

  # En tu bloque de ASIGNACION DE ROLES A PERSONAS agrega:
  # [vendedor3, rol_vendedor],
  # [vendedor4, rol_vendedor],
  # [vendedor5, rol_vendedor],
  # [vendedor6, rol_vendedor],

  # ASIGNACION DE ROLES A PERSONAS
  [
    [ admin, rol_admin ],
    [ vendedor1, rol_vendedor ],
    [ vendedor2, rol_vendedor ],
    [ cliente1, rol_cliente ],
    [ cliente2, rol_cliente ],
    [ vendedor3, rol_vendedor ],
    [ vendedor4, rol_vendedor ],
    [ vendedor5, rol_vendedor ],
    [ vendedor6, rol_vendedor ]
  ].each do |persona, role|
    PersonaRole.find_or_create_by!(persona: persona, role: role)
  end

# db/seeds_extra.rb
# ============================================================
# DATOS ADICIONALES: 20 vendedores, ~300 productos, 100 juegos
# ============================================================
# Uso: Añadir al final de db/seeds.rb:
#   load Rails.root.join("db", "seeds_extra.rb")
# O ejecutar directamente:
#   rails runner "load Rails.root.join('db','seeds_extra.rb')"
# ============================================================

puts "Seedeando datos extra (vendedores, productos, juegos)..."

  rol_vendedor = Role.find_by!(nombre_rol: "vendedor")

  # ============================================================
  # 20 NUEVOS VENDEDORES
  # ============================================================

  nuevos_vendedores = [
    { email: "v07@ucdigital.cl", correo_electronico: "v07@ucdigital.cl", username: "nitro_builds",      nombres: "Rodrigo",   apellidos: "Castillo",  numero_telefonico: "+56911110001", direccion: "Nunoa 333, Santiago",               rut: "10234567-K", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v08@ucdigital.cl", correo_electronico: "v08@ucdigital.cl", username: "ultra_pc_store",    nombres: "Camila",    apellidos: "Vargas",    numero_telefonico: "+56911110002", direccion: "La Florida 500, Santiago",          rut: "11345678-9", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v09@ucdigital.cl", correo_electronico: "v09@ucdigital.cl", username: "next_level_gaming", nombres: "Sebastian", apellidos: "Torres",    numero_telefonico: "+56911110003", direccion: "San Miguel 200, Santiago",          rut: "12456789-0", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v10@ucdigital.cl", correo_electronico: "v10@ucdigital.cl", username: "mega_tech_cl",      nombres: "Natalia",   apellidos: "Fuentes",   numero_telefonico: "+56911110004", direccion: "Maipu 800, Santiago",               rut: "13567890-1", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v11@ucdigital.cl", correo_electronico: "v11@ucdigital.cl", username: "turbo_components",  nombres: "Felipe",    apellidos: "Navarro",   numero_telefonico: "+56911110005", direccion: "Pudahuel 150, Santiago",            rut: "14678901-2", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v12@ucdigital.cl", correo_electronico: "v12@ucdigital.cl", username: "elite_hardware",    nombres: "Daniela",   apellidos: "Munoz",     numero_telefonico: "+56911110006", direccion: "El Bosque 900, Santiago",           rut: "15789012-3", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v13@ucdigital.cl", correo_electronico: "v13@ucdigital.cl", username: "pc_universe",       nombres: "Ignacio",   apellidos: "Riquelme",  numero_telefonico: "+56911110007", direccion: "Recoleta 400, Santiago",            rut: "16890123-4", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v14@ucdigital.cl", correo_electronico: "v14@ucdigital.cl", username: "digital_republic",  nombres: "Valentina", apellidos: "Araya",     numero_telefonico: "+56911110008", direccion: "Quilicura 700, Santiago",           rut: "17901234-5", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v15@ucdigital.cl", correo_electronico: "v15@ucdigital.cl", username: "giga_store_cl",     nombres: "Cristobal", apellidos: "Sepulveda", numero_telefonico: "+56911110009", direccion: "Renca 100, Santiago",               rut: "18012345-6", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v16@ucdigital.cl", correo_electronico: "v16@ucdigital.cl", username: "precision_builds",  nombres: "Andrea",    apellidos: "Molina",    numero_telefonico: "+56911110010", direccion: "Estacion Central 600, Santiago",    rut: "19123456-7", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v17@ucdigital.cl", correo_electronico: "v17@ucdigital.cl", username: "power_house_pc",    nombres: "Tomas",     apellidos: "Espinoza",  numero_telefonico: "+56911110011", direccion: "Cerrillos 300, Santiago",           rut: "20234567-8", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v18@ucdigital.cl", correo_electronico: "v18@ucdigital.cl", username: "socket_masters",    nombres: "Claudia",   apellidos: "Jimenez",   numero_telefonico: "+56911110012", direccion: "Lo Espejo 450, Santiago",           rut: "21345678-9", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v19@ucdigital.cl", correo_electronico: "v19@ucdigital.cl", username: "rgb_kingdom",       nombres: "Benjamin",  apellidos: "Castro",    numero_telefonico: "+56911110013", direccion: "Lo Barnechea 200, Santiago",        rut: "22456789-K", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v20@ucdigital.cl", correo_electronico: "v20@ucdigital.cl", username: "overclocking_cl",   nombres: "Fernanda",  apellidos: "Rojas",     numero_telefonico: "+56911110014", direccion: "Huechuraba 100, Santiago",          rut: "23567890-0", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v21@ucdigital.cl", correo_electronico: "v21@ucdigital.cl", username: "budget_builds_cl",  nombres: "Diego",     apellidos: "Cortes",    numero_telefonico: "+56911110015", direccion: "Conchali 800, Santiago",            rut: "24678901-1", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v22@ucdigital.cl", correo_electronico: "v22@ucdigital.cl", username: "pro_gamer_gear",    nombres: "Isabella",  apellidos: "Reyes",     numero_telefonico: "+56911110016", direccion: "San Joaquin 550, Santiago",         rut: "25789012-2", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v23@ucdigital.cl", correo_electronico: "v23@ucdigital.cl", username: "silicon_valley_cl", nombres: "Mateo",     apellidos: "Guerrero",  numero_telefonico: "+56911110017", direccion: "P. Aguirre Cerda 350, Santiago",    rut: "26890123-3", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v24@ucdigital.cl", correo_electronico: "v24@ucdigital.cl", username: "max_performance",   nombres: "Gabriela",  apellidos: "Salazar",   numero_telefonico: "+56911110018", direccion: "Lo Prado 700, Santiago",            rut: "27901234-4", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v25@ucdigital.cl", correo_electronico: "v25@ucdigital.cl", username: "pc_factory_cl",     nombres: "Andres",    apellidos: "Morales",   numero_telefonico: "+56911110019", direccion: "Cerro Navia 400, Santiago",         rut: "28012345-5", estado_vendedor: "habilitado", password: "Vendedor123!" },
    { email: "v26@ucdigital.cl", correo_electronico: "v26@ucdigital.cl", username: "tech_wizard_cl",    nombres: "Patricia",  apellidos: "Ibanez",    numero_telefonico: "+56911110020", direccion: "San Ramon 200, Santiago",           rut: "29123456-6", estado_vendedor: "habilitado", password: "Vendedor123!" }
  ]

  vs = {}
  nuevos_vendedores.each do |attrs|
    persona = Persona.find_or_initialize_by(email: attrs[:email])
    persona.assign_attributes(attrs)
    persona.save!
    vs[attrs[:username]] = persona
    PersonaRole.find_or_create_by!(persona: persona, role: rol_vendedor)
  end

  n07 = vs["nitro_builds"]
  n08 = vs["ultra_pc_store"]
  n09 = vs["next_level_gaming"]
  n10 = vs["mega_tech_cl"]
  n11 = vs["turbo_components"]
  n12 = vs["elite_hardware"]
  n13 = vs["pc_universe"]
  n14 = vs["digital_republic"]
  n15 = vs["giga_store_cl"]
  n16 = vs["precision_builds"]
  n17 = vs["power_house_pc"]
  n18 = vs["socket_masters"]
  n19 = vs["rgb_kingdom"]
  n20 = vs["overclocking_cl"]
  n21 = vs["budget_builds_cl"]
  n22 = vs["pro_gamer_gear"]
  n23 = vs["silicon_valley_cl"]
  n24 = vs["max_performance"]
  n25 = vs["pc_factory_cl"]
  n26 = vs["tech_wizard_cl"]

  puts "Vendedores extra guardados."

  # ============================================================
  # ~300 PRODUCTOS (15 por cada uno de los 20 vendedores)
  # ============================================================

  productos_extra = [

    # ── n07 nitro_builds — GPUs (15) ─────────────────────────────────────────
    { vendedor: n07, nombre: "NVIDIA GeForce RTX 4090 FE 24GB",           marca: "NVIDIA",       categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "La GPU mas potente del mercado para 4K sin concesiones",                  precio: 1799990, stock: 3,  rank: 99 },
    { vendedor: n07, nombre: "NVIDIA GeForce RTX 4080 16GB MSI Gaming X", marca: "MSI",          categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "Gama alta para 4K gaming fluido con ray tracing activado",                precio: 999990,  stock: 4,  rank: 95 },
    { vendedor: n07, nombre: "NVIDIA GeForce RTX 4070 Ti 12GB ASUS TUF",  marca: "ASUS",         categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "1440p y entrada a 4K sin compromisos, disipacion TUF triple",             precio: 779990,  stock: 6,  rank: 91 },
    { vendedor: n07, nombre: "NVIDIA GeForce RTX 4070 12GB Gigabyte OC",  marca: "Gigabyte",     categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "Excelente relacion rendimiento/precio para 1440p gaming",                 precio: 609990,  stock: 8,  rank: 87 },
    { vendedor: n07, nombre: "NVIDIA GeForce RTX 4060 8GB Zotac Twin",    marca: "Zotac",        categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "GPU compacta y eficiente para 1080p alto y DLSS 3",                       precio: 339990,  stock: 14, rank: 76 },
    { vendedor: n07, nombre: "AMD Radeon RX 7900 XT 20GB Sapphire Nitro", marca: "Sapphire",     categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "20GB VRAM para workloads exigentes y 4K gaming",                          precio: 799990,  stock: 4,  rank: 92 },
    { vendedor: n07, nombre: "AMD Radeon RX 6800 XT 16GB PowerColor",     marca: "PowerColor",   categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "Generacion anterior con muy buen rendimiento en 1440p",                   precio: 449990,  stock: 5,  rank: 83 },
    { vendedor: n07, nombre: "Intel Arc B580 12GB Limited Edition",        marca: "Intel",        categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "12GB VRAM a precio de gama media, ideal para 1440p",                      precio: 309990,  stock: 10, rank: 76 },
    { vendedor: n07, nombre: "NVIDIA GeForce RTX 3090 Ti 24GB usado",      marca: "NVIDIA",       categoria: "GPU",           condicion: "usado",  estado_publicacion: "activo",  descripcion: "24GB VRAM, potente para IA y rendering, excelente estado",                precio: 749990,  stock: 2,  rank: 89 },
    { vendedor: n07, nombre: "AMD Radeon RX 6750 XT 12GB XFX Speedster",  marca: "XFX",          categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "1440p gaming a precio muy competitivo con 12GB VRAM",                     precio: 399990,  stock: 7,  rank: 79 },
    { vendedor: n07, nombre: "NVIDIA GeForce RTX 3080 Ti 12GB usado",      marca: "NVIDIA",       categoria: "GPU",           condicion: "usado",  estado_publicacion: "activo",  descripcion: "GPU de gen anterior en perfecto estado, gran 1440p",                      precio: 569990,  stock: 3,  rank: 86 },
    { vendedor: n07, nombre: "AMD Radeon RX 7600 XT 16GB Gigabyte",       marca: "Gigabyte",     categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "16GB en rango medio, preparada para texturas de alta resolucion",         precio: 349990,  stock: 9,  rank: 78 },
    { vendedor: n07, nombre: "NVIDIA GeForce RTX 4060 Ti 16GB EVGA",       marca: "EVGA",         categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "16GB VRAM en gama media-alta para el futuro",                             precio: 479990,  stock: 6,  rank: 81 },
    { vendedor: n07, nombre: "AMD Radeon RX 6650 XT 8GB Sapphire Pulse",  marca: "Sapphire",     categoria: "GPU",           condicion: "nuevo",  estado_publicacion: "activo",  descripcion: "Rango economico AMD con buen rendimiento en 1080p alto",                  precio: 249990,  stock: 11, rank: 70 },
    { vendedor: n07, nombre: "NVIDIA GeForce RTX 3070 Ti 8GB usado",       marca: "NVIDIA",       categoria: "GPU",           condicion: "usado",  estado_publicacion: "activo",  descripcion: "Gran rendimiento 1440p a precio de segunda mano",                         precio: 349990,  stock: 4,  rank: 82 },

    # ── n08 ultra_pc_store — CPUs (15) ───────────────────────────────────────
    { vendedor: n08, nombre: "Intel Core Ultra 9 285K",              marca: "Intel",  categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "CPU Arrow Lake tope de gama con 24 nucleos y alta eficiencia",         precio: 549990, stock: 4,  rank: 96 },
    { vendedor: n08, nombre: "Intel Core Ultra 7 265K",              marca: "Intel",  categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "20 nucleos Arrow Lake para gaming competitivo y productividad",        precio: 419990, stock: 6,  rank: 91 },
    { vendedor: n08, nombre: "Intel Core Ultra 5 245K",              marca: "Intel",  categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "14 nucleos accesibles de nueva generacion Intel",                     precio: 299990, stock: 9,  rank: 82 },
    { vendedor: n08, nombre: "AMD Ryzen 9 9950X",                    marca: "AMD",    categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "16 nucleos Zen 5 para workstations y streaming profesional",           precio: 649990, stock: 3,  rank: 97 },
    { vendedor: n08, nombre: "AMD Ryzen 9 9900X",                    marca: "AMD",    categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "12 nucleos Zen 5, rapido y eficiente para creadores de contenido",    precio: 479990, stock: 5,  rank: 93 },
    { vendedor: n08, nombre: "AMD Ryzen 7 9700X",                    marca: "AMD",    categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "8 nucleos Zen 5 ideales para gaming de alto nivel",                   precio: 329990, stock: 8,  rank: 88 },
    { vendedor: n08, nombre: "AMD Ryzen 5 9600X",                    marca: "AMD",    categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "6 nucleos Zen 5 de excelente relacion calidad/precio para gaming",    precio: 249990, stock: 12, rank: 84 },
    { vendedor: n08, nombre: "Intel Core i9-13900KS Special Edition", marca: "Intel", categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Version Special Edition con mayor boost clock, hasta 6.0GHz",        precio: 499990, stock: 3,  rank: 93 },
    { vendedor: n08, nombre: "Intel Core i7-13700K",                 marca: "Intel",  categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "16 nucleos LGA1700, excelente para gaming y streaming simultaneo",    precio: 319990, stock: 7,  rank: 83 },
    { vendedor: n08, nombre: "Intel Core i5-13600K",                 marca: "Intel",  categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "14 nucleos, rey calidad/precio de Intel 13th gen",                   precio: 249990, stock: 10, rank: 80 },
    { vendedor: n08, nombre: "AMD Ryzen 9 7950X3D",                  marca: "AMD",    categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "El CPU de gaming mas rapido del mundo, 16 nucleos 3D V-Cache",        precio: 699990, stock: 2,  rank: 98 },
    { vendedor: n08, nombre: "AMD Ryzen 9 7950X",                    marca: "AMD",    categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "16 nucleos AM5 para estaciones de trabajo exigentes",                 precio: 569990, stock: 3,  rank: 95 },
    { vendedor: n08, nombre: "AMD Ryzen 5 7600X",                    marca: "AMD",    categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "6 nucleos AM5 rapidos con bajo consumo en idle",                     precio: 239990, stock: 14, rank: 78 },
    { vendedor: n08, nombre: "Intel Core i5-12600K",                 marca: "Intel",  categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "10 nucleos de gen anterior, muy buena opcion economica",              precio: 199990, stock: 9,  rank: 75 },
    { vendedor: n08, nombre: "AMD Ryzen 5 5600 bulk sin cooler",     marca: "AMD",    categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Version OEM sin cooler para quienes ya tienen refrigeracion propia", precio: 109990, stock: 16, rank: 66 },

    # ── n09 next_level_gaming — Monitores (8) + Perifericos (7) ──────────────
    { vendedor: n09, nombre: "LG UltraGear OLED 27\" 4K 240Hz",                marca: "LG",          categoria: "Monitor",    condicion: "nuevo",  estado_publicacion: "activo", descripcion: "Monitor OLED 4K con 240Hz para gaming de maxima calidad",            precio: 999990,  stock: 2,  rank: 98 },
    { vendedor: n09, nombre: "ASUS ROG Swift OLED PG27AQDM 27\" QD-OLED",      marca: "ASUS",        categoria: "Monitor",    condicion: "nuevo",  estado_publicacion: "activo", descripcion: "QD-OLED 1440p 240Hz, colores perfectos y gaming de elite",            precio: 899990,  stock: 3,  rank: 97 },
    { vendedor: n09, nombre: "Samsung Odyssey OLED G8 34\" 175Hz Ultrawide",   marca: "Samsung",     categoria: "Monitor",    condicion: "nuevo",  estado_publicacion: "activo", descripcion: "Ultrawide QD-OLED curvo para inmersion total en juegos AAA",          precio: 1099990, stock: 2,  rank: 97 },
    { vendedor: n09, nombre: "Gigabyte M32U 32\" 4K 144Hz IPS",                marca: "Gigabyte",    categoria: "Monitor",    condicion: "nuevo",  estado_publicacion: "activo", descripcion: "4K IPS con 144Hz y KVM integrado para productividad y gaming",       precio: 449990,  stock: 5,  rank: 87 },
    { vendedor: n09, nombre: "AOC CU34G2X 34\" Ultrawide VA 144Hz",            marca: "AOC",         categoria: "Monitor",    condicion: "nuevo",  estado_publicacion: "activo", descripcion: "VA Ultrawide curvo 2560x1080 144Hz, balance precio/inmersion",        precio: 329990,  stock: 6,  rank: 84 },
    { vendedor: n09, nombre: "ASUS TUF Gaming VG27AQM 27\" 1440p 270Hz IPS",  marca: "ASUS",        categoria: "Monitor",    condicion: "nuevo",  estado_publicacion: "activo", descripcion: "IPS 1440p con 270Hz para FPS competitivo exigente",                  precio: 399990,  stock: 4,  rank: 89 },
    { vendedor: n09, nombre: "Dell S2722DGM 27\" QHD 165Hz VA",               marca: "Dell",        categoria: "Monitor",    condicion: "nuevo",  estado_publicacion: "activo", descripcion: "VA 1440p curvado, excelente contraste para juegos y peliculas",      precio: 269990,  stock: 7,  rank: 81 },
    { vendedor: n09, nombre: "BenQ MOBIUZ EX2710U 27\" 4K 144Hz IPS",        marca: "BenQ",        categoria: "Monitor",    condicion: "nuevo",  estado_publicacion: "activo", descripcion: "IPS 4K gaming con HDR600 y colores muy precisos",                    precio: 529990,  stock: 4,  rank: 88 },
    { vendedor: n09, nombre: "SteelSeries Arctis Nova Pro Wireless",           marca: "SteelSeries", categoria: "Perifericos", condicion: "nuevo",  estado_publicacion: "activo", descripcion: "Auriculares flagship inalambricos con ANC y audio premium",          precio: 199990,  stock: 8,  rank: 94 },
    { vendedor: n09, nombre: "Logitech G Pro X Superlight 2 DEX",              marca: "Logitech",    categoria: "Perifericos", condicion: "nuevo",  estado_publicacion: "activo", descripcion: "Mouse competitivo extremo con sensor HERO 2 y 60g de peso",          precio: 159990,  stock: 6,  rank: 93 },
    { vendedor: n09, nombre: "Razer DeathAdder V3 Pro Wireless",               marca: "Razer",       categoria: "Perifericos", condicion: "nuevo",  estado_publicacion: "activo", descripcion: "Mouse ergonomico inalambrico ultra ligero para FPS",                  precio: 129990,  stock: 10, rank: 90 },
    { vendedor: n09, nombre: "Corsair K100 RGB Optical-Mechanical",            marca: "Corsair",     categoria: "Perifericos", condicion: "nuevo",  estado_publicacion: "activo", descripcion: "Teclado premium con switches opticos, macro wheel y RGB",            precio: 179990,  stock: 5,  rank: 88 },
    { vendedor: n09, nombre: "Logitech G915 TKL Lightspeed Wireless",         marca: "Logitech",    categoria: "Perifericos", condicion: "nuevo",  estado_publicacion: "activo", descripcion: "TKL inalambrico de perfil bajo con GL Linear switches",              precio: 149990,  stock: 7,  rank: 86 },
    { vendedor: n09, nombre: "Elgato Wave:3 Microfono USB Condensador",        marca: "Elgato",      categoria: "Perifericos", condicion: "nuevo",  estado_publicacion: "activo", descripcion: "Microfono de condensador cardiode USB para streaming y podcast",     precio: 129990,  stock: 9,  rank: 83 },
    { vendedor: n09, nombre: "Logitech G923 Racing Wheel + Pedales",           marca: "Logitech",    categoria: "Perifericos", condicion: "nuevo",  estado_publicacion: "activo", descripcion: "Volante con TRUEFORCE feedback para PC y consolas",                  precio: 249990,  stock: 3,  rank: 81 },

    # ── n10 mega_tech_cl — RAM (8) + Almacenamiento (7) ──────────────────────
    { vendedor: n10, nombre: "G.Skill Trident Z5 RGB 32GB DDR5 6400",     marca: "G.Skill",        categoria: "RAM",            condicion: "nuevo", estado_publicacion: "activo", descripcion: "Kit 2x16GB DDR5 6400MHz CL32, maxima velocidad con RGB elegante",   precio: 159990, stock: 10, rank: 88 },
    { vendedor: n10, nombre: "Corsair Dominator Titanium 64GB DDR5 6400",  marca: "Corsair",        categoria: "RAM",            condicion: "nuevo", estado_publicacion: "activo", descripcion: "Kit 2x32GB DDR5 para estaciones de trabajo y render profesional",   precio: 299990, stock: 5,  rank: 90 },
    { vendedor: n10, nombre: "Kingston Fury Renegade 32GB DDR5 6000",      marca: "Kingston",       categoria: "RAM",            condicion: "nuevo", estado_publicacion: "activo", descripcion: "Kit 2x16GB DDR5 6000MHz CL30, excelente rendimiento y precio",      precio: 144990, stock: 12, rank: 86 },
    { vendedor: n10, nombre: "TeamGroup T-Force Delta RGB 32GB DDR5 6200", marca: "TeamGroup",      categoria: "RAM",            condicion: "nuevo", estado_publicacion: "activo", descripcion: "Kit 2x16GB DDR5 con RGB llamativo y buenas latencias",              precio: 139990, stock: 9,  rank: 82 },
    { vendedor: n10, nombre: "Crucial Pro 32GB DDR4 3200 Kit",             marca: "Crucial",        categoria: "RAM",            condicion: "nuevo", estado_publicacion: "activo", descripcion: "Kit 2x16GB DDR4 economico y confiable para AM4 y LGA1700",          precio: 64990,  stock: 20, rank: 65 },
    { vendedor: n10, nombre: "G.Skill Ripjaws V 16GB DDR4 3600 Low Profile", marca: "G.Skill",       categoria: "RAM",            condicion: "nuevo", estado_publicacion: "activo", descripcion: "Kit 2x8GB DDR4 XMP 3600MHz sin RGB, a bajo perfil",                precio: 44990,  stock: 25, rank: 64 },
    { vendedor: n10, nombre: "Patriot Viper Steel 16GB DDR4 3200",         marca: "Patriot",        categoria: "RAM",            condicion: "nuevo", estado_publicacion: "activo", descripcion: "RAM rapida y economica con buen margen de overclocking",            precio: 39990,  stock: 22, rank: 61 },
    { vendedor: n10, nombre: "HyperX Fury 8GB DDR4 2666 modulo individual", marca: "HyperX",         categoria: "RAM",            condicion: "nuevo", estado_publicacion: "activo", descripcion: "Modulo suelto para ampliar RAM existente sin reemplazar el kit",    precio: 22990,  stock: 30, rank: 48 },
    { vendedor: n10, nombre: "Samsung 990 Pro 4TB NVMe PCIe 5.0",          marca: "Samsung",        categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "SSD flagship 4TB con las maximas velocidades del mercado",          precio: 399990, stock: 4,  rank: 97 },
    { vendedor: n10, nombre: "WD Black SN850X 4TB PCIe 4.0 NVMe",         marca: "Western Digital", categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "SSD de alto rendimiento 4TB perfecto para PS5 y PC gamer",         precio: 329990, stock: 5,  rank: 95 },
    { vendedor: n10, nombre: "Seagate FireCuda 530 2TB PCIe 4.0",          marca: "Seagate",        categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "7300MB/s lectura, uno de los NVMe mas rapidos del mercado",        precio: 179990, stock: 8,  rank: 93 },
    { vendedor: n10, nombre: "Crucial T700 2TB PCIe 5.0 NVMe",             marca: "Crucial",        categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "PCIe 5.0 de primera generacion, hasta 12400MB/s de lectura",       precio: 249990, stock: 5,  rank: 96 },
    { vendedor: n10, nombre: "ADATA XPG Gammix S70 Blade 2TB PCIe 4.0",   marca: "ADATA XPG",      categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "NVMe rapido con excelente disipacion termica incluida",             precio: 149990, stock: 10, rank: 88 },
    { vendedor: n10, nombre: "Toshiba X300 8TB HDD 7200RPM",               marca: "Toshiba",        categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "HDD de alta capacidad para backups y almacenamiento masivo",        precio: 129990, stock: 7,  rank: 68 },
    { vendedor: n10, nombre: "Samsung 870 QVO 4TB SATA SSD",               marca: "Samsung",        categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "SATA SSD de gran capacidad para almacenamiento secundario",         precio: 159990, stock: 6,  rank: 74 },

    # ── n11 turbo_components — Fuentes de poder (8) + Gabinetes (7) ──────────
    { vendedor: n11, nombre: "Seasonic Prime TX-1000W Titanium Modular",   marca: "Seasonic",       categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "1000W Titanium 80+ totalmente modular, garantia de 12 anos",        precio: 279990, stock: 4,  rank: 97 },
    { vendedor: n11, nombre: "Corsair AX1000 Titanium 80+ Modular",        marca: "Corsair",        categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "1000W Titanium muy silenciosa con ventilador zero-rpm en carga baja", precio: 259990, stock: 4,  rank: 96 },
    { vendedor: n11, nombre: "EVGA SuperNOVA 1000 G7 Gold Modular",        marca: "EVGA",           categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "1000W Gold totalmente modular de reconocida calidad",               precio: 219990, stock: 6,  rank: 92 },
    { vendedor: n11, nombre: "Fractal Ion+ 760W Platinum Modular",         marca: "Fractal Design", categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "760W Platinum modular, silenciosa y compacta para ATX",             precio: 189990, stock: 7,  rank: 90 },
    { vendedor: n11, nombre: "Thermaltake Toughpower GF3 850W Gold",       marca: "Thermaltake",    categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "850W Gold con cable PCIe 5.0 nativo para RTX 4000 y RX 7000",       precio: 149990, stock: 8,  rank: 87 },
    { vendedor: n11, nombre: "Cooler Master V850 Gold SFX Modular",        marca: "Cooler Master",  categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "850W SFX Gold para builds Mini-ITX de muy alto rendimiento",        precio: 179990, stock: 5,  rank: 88 },
    { vendedor: n11, nombre: "MSI MAG A750GL PCIe5 750W Gold",             marca: "MSI",            categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "750W Gold con conector PCIe 5.0 a muy buen precio",                 precio: 109990, stock: 10, rank: 82 },
    { vendedor: n11, nombre: "Antec HCG850 Gold Semi-Modular",             marca: "Antec",          categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "850W Gold semi-modular con excelente calidad de componentes internos", precio: 119990, stock: 9,  rank: 83 },
    { vendedor: n11, nombre: "Fractal Design Torrent Compact RGB Black",   marca: "Fractal Design", categoria: "Gabinete",        condicion: "nuevo", estado_publicacion: "activo", descripcion: "mATX con flujo de aire bestial y frontal de rejilla",               precio: 129990, stock: 6,  rank: 89 },
    { vendedor: n11, nombre: "Lian Li O11 Dynamic EVO XL Full Tower",      marca: "Lian Li",        categoria: "Gabinete",        condicion: "nuevo", estado_publicacion: "activo", descripcion: "Gabinete Full Tower de doble camara para builds extremos",          precio: 199990, stock: 3,  rank: 94 },
    { vendedor: n11, nombre: "Phanteks Eclipse P500A Mesh DRGB",           marca: "Phanteks",       categoria: "Gabinete",        condicion: "nuevo", estado_publicacion: "activo", descripcion: "ATX con panel frontal de malla y excelente flujo de aire",          precio: 109990, stock: 7,  rank: 88 },
    { vendedor: n11, nombre: "be quiet! Pure Base 500DX ARGB",             marca: "be quiet!",      categoria: "Gabinete",        condicion: "nuevo", estado_publicacion: "activo", descripcion: "ATX silencioso con 3 ventiladores ARGB incluidos y buen aislamiento", precio: 99990,  stock: 8,  rank: 85 },
    { vendedor: n11, nombre: "Cooler Master HAF 700 EVO Full Tower",       marca: "Cooler Master",  categoria: "Gabinete",        condicion: "nuevo", estado_publicacion: "activo", descripcion: "Full tower de maximo airflow con pantalla LCD frontal incorporada",  precio: 259990, stock: 2,  rank: 91 },
    { vendedor: n11, nombre: "Corsair 5000D Airflow Tempered Glass",       marca: "Corsair",        categoria: "Gabinete",        condicion: "nuevo", estado_publicacion: "activo", descripcion: "ATX con excelente flujo y gran capacidad para radiadores AIO",      precio: 119990, stock: 6,  rank: 87 },
    { vendedor: n11, nombre: "Jonsbo U4 Plus ARGB Mid Tower",              marca: "Jonsbo",         categoria: "Gabinete",        condicion: "nuevo", estado_publicacion: "activo", descripcion: "ATX compacto con iluminacion ARGB sincronizada y buen precio",      precio: 79990,  stock: 9,  rank: 78 },

    # ── n12 elite_hardware — Refrigeracion (8) + Gabinetes (7) ───────────────
    { vendedor: n12, nombre: "Noctua NH-D15 Chromax Black 2x140mm",        marca: "Noctua",         categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "El mejor cooler de aire del mercado, absolutamente silencioso",       precio: 109990, stock: 6,  rank: 96 },
    { vendedor: n12, nombre: "be quiet! Dark Rock Pro 4 250W TDP",         marca: "be quiet!",      categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Torre doble extremadamente silenciosa para CPUs de alto consumo",    precio: 99990,  stock: 8,  rank: 93 },
    { vendedor: n12, nombre: "Scythe Fuma 3 ARGB Asymmetric",              marca: "Scythe",         categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Cooler doble asimetrico que entra en la mayoria de cases ATX",       precio: 64990,  stock: 10, rank: 89 },
    { vendedor: n12, nombre: "Corsair iCUE H150i Elite Capellix XT 360",   marca: "Corsair",        categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "AIO 360mm con bomba de alta velocidad y RGB CAPELLIX",              precio: 169990, stock: 5,  rank: 91 },
    { vendedor: n12, nombre: "Lian Li Galahad II LCD 360mm AIO",           marca: "Lian Li",        categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "AIO premium con pantalla LCD en el bloque de la bomba",             precio: 199990, stock: 4,  rank: 93 },
    { vendedor: n12, nombre: "NZXT Kraken Elite 360 LCD RGB",               marca: "NZXT",           categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "AIO 360mm con pantalla LCD personalizable en la cabeza",            precio: 229990, stock: 3,  rank: 94 },
    { vendedor: n12, nombre: "DeepCool ASSASSIN IV Dual Tower",             marca: "DeepCool",       categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Cooler de doble torre, gran rival del NH-D15 a menor precio",       precio: 89990,  stock: 7,  rank: 92 },
    { vendedor: n12, nombre: "Arctic Freezer 36 A-RGB 120mm",              marca: "Arctic",         categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Cooler de una torre economico con ARGB y buen rendimiento",          precio: 34990,  stock: 18, rank: 74 },
    { vendedor: n12, nombre: "Thermaltake Core P3 TG White Open Frame",    marca: "Thermaltake",    categoria: "Gabinete",      condicion: "nuevo", estado_publicacion: "activo", descripcion: "Gabinete open-frame para builds de exhibicion espectacular",         precio: 179990, stock: 3,  rank: 87 },
    { vendedor: n12, nombre: "NZXT H7 Flow 2024 ATX Mid Tower",            marca: "NZXT",           categoria: "Gabinete",      condicion: "nuevo", estado_publicacion: "activo", descripcion: "ATX actualizado con frontal de malla total y excelente airflow",     precio: 129990, stock: 5,  rank: 86 },
    { vendedor: n12, nombre: "Silverstone FARA R1 Pro Mesh White",         marca: "Silverstone",    categoria: "Gabinete",      condicion: "nuevo", estado_publicacion: "activo", descripcion: "ATX compacto blanco con excelente flujo de aire a bajo precio",     precio: 59990,  stock: 11, rank: 79 },
    { vendedor: n12, nombre: "Fractal Design Pop Air RGB ATX",             marca: "Fractal Design", categoria: "Gabinete",      condicion: "nuevo", estado_publicacion: "activo", descripcion: "ATX colorido con 3 ventiladores ARGB y vidrio templado lateral",    precio: 89990,  stock: 8,  rank: 82 }
  ]

  productos_extra.each do |attrs|
    vendedor = attrs.delete(:vendedor)
    producto = Producto.find_or_initialize_by(vendedor: vendedor, nombre: attrs[:nombre])
    producto.assign_attributes(attrs)
    producto.publicado_at ||= Time.current
    producto.save!
  end

  puts "Productos extra guardados."

  # PRODUCTOS ---------------------------------------------------------------------

  productos_data = [
    # === TARJETAS GRÁFICAS (GPUs) ===
    { vendedor: vendedor3, nombre: "AMD Radeon RX 6600", marca: "AMD", categoria: "GPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Excelente para 1080p a bajo costo", precio: 229990, stock: 12, rank: 65 },
    { vendedor: vendedor4, nombre: "NVIDIA RTX 3060 12GB", marca: "NVIDIA", categoria: "GPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Rey del 1080p con buen VRAM", precio: 289990, stock: 15, rank: 70 },
    { vendedor: vendedor5, nombre: "AMD Radeon RX 7600", marca: "AMD", categoria: "GPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Rendimiento sólido en 1080p actual", precio: 279990, stock: 10, rank: 72 },
    { vendedor: vendedor6, nombre: "NVIDIA RTX 4070 Ti Super", marca: "NVIDIA", categoria: "GPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Rendimiento bestial para 1440p y 4K", precio: 849990, stock: 5, rank: 93 },
    { vendedor: vendedor3, nombre: "Intel Arc A770 16GB", marca: "Intel", categoria: "GPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Alternativa interesante con mucha VRAM", precio: 319990, stock: 8, rank: 71 },
    { vendedor: vendedor4, nombre: "NVIDIA GTX 1650", marca: "NVIDIA", categoria: "GPU", condicion: "usado", estado_publicacion: "activo", descripcion: "GPU de entrada para presupuestos muy bajos", precio: 99990, stock: 4, rank: 45 },
    { vendedor: vendedor5, nombre: "AMD Radeon RX 7900 GRE", marca: "AMD", categoria: "GPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Alta gama a precio competitivo", precio: 629990, stock: 6, rank: 88 },

    # === PROCESADORES (CPUs) ===
    { vendedor: vendedor6, nombre: "AMD Ryzen 5 5600X", marca: "AMD", categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Clásico imbatible calidad/precio", precio: 149990, stock: 20, rank: 68 },
    { vendedor: vendedor3, nombre: "Intel Core i3-12100F", marca: "Intel", categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Mejor procesador de entrada para gaming", precio: 89990, stock: 15, rank: 55 },
    { vendedor: vendedor4, nombre: "AMD Ryzen 7 5700X3D", marca: "AMD", categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Actualización perfecta para plataforma AM4", precio: 259990, stock: 10, rank: 82 },
    { vendedor: vendedor5, nombre: "Intel Core i5-13400F", marca: "Intel", categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "10 núcleos, excelente para todo uso", precio: 219990, stock: 12, rank: 74 },
    { vendedor: vendedor6, nombre: "AMD Ryzen 9 5900X", marca: "AMD", categoria: "CPU", condicion: "usado", estado_publicacion: "activo", descripcion: "12 núcleos potentes en perfecto estado", precio: 289990, stock: 3, rank: 85 },
    { vendedor: vendedor3, nombre: "Intel Core i7-12700K", marca: "Intel", categoria: "CPU", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Alto rendimiento para gaming y trabajo", precio: 299990, stock: 7, rank: 80 },

    # === PLACAS MADRE ===
    { vendedor: vendedor4, nombre: "MSI B550M PRO-VDH WIFI", marca: "MSI", categoria: "Placa madre", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Placa AM4 económica con WiFi integrado", precio: 109990, stock: 18, rank: 65 },
    { vendedor: vendedor5, nombre: "Gigabyte H610M S2H", marca: "Gigabyte", categoria: "Placa madre", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Placa básica para procesadores Intel 12/13/14 gen", precio: 79990, stock: 15, rank: 50 },
    { vendedor: vendedor6, nombre: "ASUS PRIME A620M-A", marca: "ASUS", categoria: "Placa madre", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Entrada económica para la nueva plataforma AM5", precio: 119990, stock: 12, rank: 68 },
    { vendedor: vendedor3, nombre: "Gigabyte Z790 AORUS ELITE AX", marca: "Gigabyte", categoria: "Placa madre", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Placa robusta para overclock de Intel", precio: 279990, stock: 5, rank: 88 },
    { vendedor: vendedor4, nombre: "ASRock X670E PG Lightning", marca: "ASRock", categoria: "Placa madre", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Gama alta para AMD con PCIe 5.0", precio: 299990, stock: 4, rank: 90 },

    # === MEMORIA RAM ===
    { vendedor: vendedor5, nombre: "Kingston FURY Beast 16GB DDR4", marca: "Kingston", categoria: "RAM", condicion: "nuevo", estado_publicacion: "activo", descripcion: "1x16GB 3200MHz, ideal para iniciar", precio: 38990, stock: 30, rank: 60 },
    { vendedor: vendedor6, nombre: "Corsair Vengeance RGB 32GB DDR5", marca: "Corsair", categoria: "RAM", condicion: "nuevo", estado_publicacion: "activo", descripcion: "2x16GB 6000MHz CL30 con RGB", precio: 134990, stock: 15, rank: 85 },
    { vendedor: vendedor3, nombre: "Crucial Pro 64GB DDR5", marca: "Crucial", categoria: "RAM", condicion: "nuevo", estado_publicacion: "activo", descripcion: "2x32GB 5600MHz para estaciones de trabajo", precio: 199990, stock: 8, rank: 82 },
    { vendedor: vendedor4, nombre: "TeamGroup T-Force Vulcan Z 16GB", marca: "TeamGroup", categoria: "RAM", condicion: "nuevo", estado_publicacion: "activo", descripcion: "2x8GB DDR4 3200MHz económica", precio: 42990, stock: 25, rank: 62 },

    # === ALMACENAMIENTO ===
    { vendedor: vendedor5, nombre: "Kingston NV2 1TB", marca: "Kingston", categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "NVMe PCIe 4.0 económico y rápido", precio: 54990, stock: 40, rank: 68 },
    { vendedor: vendedor6, nombre: "Crucial BX500 480GB", marca: "Crucial", categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "SSD SATA básico para revivir PCs", precio: 28990, stock: 20, rank: 45 },
    { vendedor: vendedor3, nombre: "WD Blue SN580 2TB", marca: "Western Digital", categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Buen equilibrio entre capacidad y velocidad PCIe 4.0", precio: 119990, stock: 14, rank: 75 },
    { vendedor: vendedor4, nombre: "Seagate IronWolf 4TB", marca: "Seagate", categoria: "Almacenamiento", condicion: "nuevo", estado_publicacion: "activo", descripcion: "HDD diseñado para NAS o almacenamiento masivo", precio: 99990, stock: 10, rank: 70 },

    # === FUENTES DE PODER (PSU) ===
    { vendedor: vendedor5, nombre: "EVGA 500 W1", marca: "EVGA", categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "500W 80+ White, ideal para ofimática o entry gaming", precio: 45990, stock: 15, rank: 55 },
    { vendedor: vendedor6, nombre: "Corsair CX650M", marca: "Corsair", categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "650W Semi-modular 80+ Bronze", precio: 74990, stock: 12, rank: 70 },
    { vendedor: vendedor3, nombre: "XPG Core Reactor 850W", marca: "ADATA XPG", categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "850W 80+ Gold Totalmente modular, Tier A", precio: 119990, stock: 8, rank: 88 },
    { vendedor: vendedor4, nombre: "Be Quiet! Dark Power 13 1000W", marca: "Be Quiet!", categoria: "Fuente de poder", condicion: "nuevo", estado_publicacion: "activo", descripcion: "1000W 80+ Titanium, silencio absoluto", precio: 249990, stock: 3, rank: 95 },

    # === GABINETES ===
    { vendedor: vendedor5, nombre: "DeepCool MACUBE 110", marca: "DeepCool", categoria: "Gabinete", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Gabinete Micro-ATX minimalista", precio: 45990, stock: 10, rank: 65 },
    { vendedor: vendedor6, nombre: "Lian Li Lancool 216", marca: "Lian Li", categoria: "Gabinete", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Excelente flujo de aire con ventiladores de 160mm", precio: 109990, stock: 6, rank: 88 },
    { vendedor: vendedor3, nombre: "Fractal Design North", marca: "Fractal Design", categoria: "Gabinete", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Diseño elegante con frontal de madera real", precio: 149990, stock: 4, rank: 92 },

    # === REFRIGERACIÓN ===
    { vendedor: vendedor4, nombre: "Thermalright Peerless Assassin 120", marca: "Thermalright", categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Cooler de aire brutal precio/rendimiento", precio: 45990, stock: 15, rank: 85 },
    { vendedor: vendedor5, nombre: "Arctic Liquid Freezer III 360", marca: "Arctic", categoria: "Refrigeracion", condicion: "nuevo", estado_publicacion: "activo", descripcion: "AIO de 360mm con radiador grueso", precio: 139990, stock: 5, rank: 94 },
    { vendedor: vendedor6, nombre: "Stock Cooler AMD Wraith Stealth", marca: "AMD", categoria: "Refrigeracion", condicion: "usado", estado_publicacion: "activo", descripcion: "Cooler de stock AMD casi sin uso", precio: 9990, stock: 8, rank: 40 },

    # === MONITORES ===
    { vendedor: vendedor3, nombre: "AOC 24G2SP 24\" 165Hz", marca: "AOC", categoria: "Monitor", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Monitor IPS 1080p, el rey calidad/precio", precio: 149990, stock: 10, rank: 78 },
    { vendedor: vendedor4, nombre: "Dell Alienware AW3423DWF", marca: "Dell", categoria: "Monitor", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Monitor QD-OLED Ultrawide para experiencia suprema", precio: 999990, stock: 2, rank: 98 },
    { vendedor: vendedor5, nombre: "ViewSonic VA2432-H 24\" 75Hz", marca: "ViewSonic", categoria: "Monitor", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Monitor IPS de oficina o entrada", precio: 89990, stock: 12, rank: 55 },

    # === PERIFÉRICOS ===
    { vendedor: vendedor6, nombre: "HyperX Cloud II", marca: "HyperX", categoria: "Perifericos", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Audífonos clásicos y duraderos con sonido 7.1", precio: 79990, stock: 15, rank: 82 },
    { vendedor: vendedor3, nombre: "Teclado Keychron V1", marca: "Keychron", categoria: "Perifericos", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Teclado mecánico custom de entrada 75%", precio: 89990, stock: 6, rank: 85 },
    { vendedor: vendedor4, nombre: "Mouse Razer Viper Mini", marca: "Razer", categoria: "Perifericos", condicion: "nuevo", estado_publicacion: "activo", descripcion: "Mouse ultraligero y económico", precio: 29990, stock: 20, rank: 75 },
    {
      vendedor: vendedor1,
      nombre: "NVIDIA RTX 4070 Super",
      marca: "NVIDIA",
      categoria: "GPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Tarjeta grafica para 1440p alto rendimiento",
      precio: 689990,
      stock: 8,
      rank: 90
    },
    {
      vendedor: vendedor1,
      nombre: "AMD Ryzen 7 7800X3D",
      marca: "AMD",
      categoria: "CPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Procesador orientado a gaming competitivo",
      precio: 379990,
      stock: 10,
      rank: 90
    },
    {
      vendedor: vendedor2,
      nombre: "Kingston Fury 32GB DDR5",
      marca: "Kingston",
      categoria: "RAM",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Kit 2x16GB 6000MHz",
      precio: 124990,
      stock: 15,
      rank: 80
    },
    {
      vendedor: vendedor2,
      nombre: "SSD NVMe 1TB WD Black SN850X",
      marca: "Western Digital",
      categoria: "Almacenamiento",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "SSD PCIe 4.0 de alto rendimiento",
      precio: 99990,
      stock: 20,
      rank: 80
    },
    {
      vendedor: vendedor2,
      nombre: "Fuente 750W 80+ Gold Corsair RM750e",
      marca: "Corsair",
      categoria: "Fuente de poder",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Fuente modular para equipos gamer",
      precio: 109990,
      stock: 12,
      rank: 750
    }, {
      vendedor: vendedor1,
      nombre: "Placa Madre ASUS TUF B650-PLUS",
      marca: "ASUS",
      categoria: "Placa madre",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Motherboard AM5 DDR5 con PCIe 5.0",
      precio: 219990,
      stock: 7,
      rank: 78
    },
    {
      vendedor: vendedor1,
      nombre: "Gabinete NZXT H5 Flow",
      marca: "NZXT",
      categoria: "Gabinete",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Gabinete ATX con buen flujo de aire",
      precio: 89990,
      stock: 9,
      rank: 73
    },
    {
      vendedor: vendedor1,
      nombre: "Disipador DeepCool AK620",
      marca: "DeepCool",
      categoria: "Refrigeracion",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Cooler de doble torre para CPU",
      precio: 64990,
      stock: 11,
      rank: 71
    },
    {
      vendedor: vendedor1,
      nombre: "Monitor LG UltraGear 27GN800 27\" 144Hz",
      marca: "LG",
      categoria: "Monitor",
      condicion: "usado",
      estado_publicacion: "activo",
      descripcion: "Monitor IPS 1440p ideal para gaming",
      precio: 189990,
      stock: 4,
      rank: 69
    },
    {
      vendedor: vendedor1,
      nombre: "Teclado Mecanico Redragon K552",
      marca: "Redragon",
      categoria: "Perifericos",
      condicion: "usado",
      estado_publicacion: "pausado",
      descripcion: "Teclado compacto con switches blue",
      precio: 29990,
      stock: 6,
      rank: 62
    },
    {
      vendedor: vendedor2,
      nombre: "AMD Radeon RX 7800 XT",
      marca: "AMD",
      categoria: "GPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "GPU para 1440p con buen rendimiento/precio",
      precio: 579990,
      stock: 5,
      rank: 82
    },
    {
      vendedor: vendedor2,
      nombre: "Intel Core i5-14600K",
      marca: "Intel",
      categoria: "CPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Procesador hibrido para gaming y productividad",
      precio: 309990,
      stock: 8,
      rank: 79
    },
    {
      vendedor: vendedor2,
      nombre: "SSD Crucial P3 Plus 2TB",
      marca: "Crucial",
      categoria: "Almacenamiento",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "NVMe PCIe 4.0 de 2TB para juegos y trabajo",
      precio: 149990,
      stock: 14,
      rank: 74
    },
    {
      vendedor: vendedor2,
      nombre: "RAM Corsair Vengeance 16GB DDR4",
      marca: "Corsair",
      categoria: "RAM",
      condicion: "usado",
      estado_publicacion: "activo",
      descripcion: "Kit 2x8GB DDR4 3200MHz en excelente estado",
      precio: 45990,
      stock: 10,
      rank: 65
    },
    {
      vendedor: vendedor2,
      nombre: "Mouse Logitech G502 HERO",
      marca: "Logitech",
      categoria: "Perifericos",
      condicion: "nuevo",
      estado_publicacion: "pausado",
      descripcion: "Mouse gamer ergonomico con sensor HERO",
      precio: 39990,
      stock: 13,
      rank: 67
    },
    {
      vendedor: vendedor1,
      nombre: "MSI GeForce RTX 4060 Ti Ventus 2X",
      marca: "MSI",
      categoria: "GPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "GPU compacta para 1080p/1440p.",
      precio: 429990,
      stock: 9,
      rank: 77
    },
    {
      vendedor: vendedor1,
      nombre: "AMD Ryzen 5 7600",
      marca: "AMD",
      categoria: "CPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "CPU eficiente para gaming y uso general.",
      precio: 229990,
      stock: 16,
      rank: 76
    },
    {
      vendedor: vendedor1,
      nombre: "ASRock B760M Steel Legend",
      marca: "ASRock",
      categoria: "Placa madre",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Placa mATX para Intel 12/13/14 gen.",
      precio: 169990,
      stock: 7,
      rank: 68
    },
    {
      vendedor: vendedor1,
      nombre: "Cooler Master Hyper 212 Black",
      marca: "Cooler Master",
      categoria: "Refrigeracion",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Disipador clasico con buen rendimiento termico.",
      precio: 39990,
      stock: 20,
      rank: 66
    },
    {
      vendedor: vendedor1,
      nombre: "Samsung Odyssey G5 32\" 165Hz",
      marca: "Samsung",
      categoria: "Monitor",
      condicion: "usado",
      estado_publicacion: "activo",
      descripcion: "Monitor QHD curvo para juegos inmersivos.",
      precio: 249990,
      stock: 3,
      rank: 70
    },
    {
      vendedor: vendedor2,
      nombre: "Gigabyte RX 7700 XT Gaming OC",
      marca: "Gigabyte",
      categoria: "GPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "GPU orientada a 1440p de alto rendimiento.",
      precio: 509990,
      stock: 6,
      rank: 80
    },
    {
      vendedor: vendedor2,
      nombre: "Intel Core i7-14700F",
      marca: "Intel",
      categoria: "CPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "CPU potente para multitarea y gaming.",
      precio: 359990,
      stock: 9,
      rank: 81
    },
    {
      vendedor: vendedor2,
      nombre: "G.Skill Ripjaws 32GB DDR4 3600",
      marca: "G.Skill",
      categoria: "RAM",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Kit 2x16GB para equipos gamer.",
      precio: 109990,
      stock: 11,
      rank: 75
    },
    {
      vendedor: vendedor2,
      nombre: "Seagate Barracuda 2TB",
      marca: "Seagate",
      categoria: "Almacenamiento",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "HDD 2TB para biblioteca de juegos.",
      precio: 59990,
      stock: 18,
      rank: 60
    },
    {
      vendedor: vendedor2,
      nombre: "Corsair 4000D Airflow",
      marca: "Corsair",
      categoria: "Gabinete",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Gabinete ATX con excelente flujo de aire.",
      precio: 99990,
      stock: 8,
      rank: 72
    },
    {
      vendedor: vendedor1,
      nombre: "NVIDIA RTX 4080 Super",
      marca: "NVIDIA",
      categoria: "GPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "GPU de gama alta para 1440p y 4K.",
      precio: 999990,
      stock: 4,
      rank: 95
    },
    {
      vendedor: vendedor1,
      nombre: "AMD Ryzen 9 7900X",
      marca: "AMD",
      categoria: "CPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Procesador de 12 nucleos para gaming y productividad.",
      precio: 439990,
      stock: 6,
      rank: 94
    },
    {
      vendedor: vendedor1,
      nombre: "ASUS ROG Strix B650E-F",
      marca: "ASUS",
      categoria: "Placa madre",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Placa AM5 premium con soporte PCIe 5.0.",
      precio: 289990,
      stock: 5,
      rank: 90
    },
    {
      vendedor: vendedor1,
      nombre: "NZXT Kraken 240",
      marca: "NZXT",
      categoria: "Refrigeracion",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "AIO de 240mm para CPUs exigentes.",
      precio: 129990,
      stock: 8,
      rank: 88
    },
    {
      vendedor: vendedor1,
      nombre: "Samsung 990 PRO 2TB",
      marca: "Samsung",
      categoria: "Almacenamiento",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "SSD NVMe rapido para juegos y trabajo.",
      precio: 169990,
      stock: 10,
      rank: 92
    },
    {
      vendedor: vendedor1,
      nombre: "Corsair RM850x",
      marca: "Corsair",
      categoria: "Fuente de poder",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Fuente modular de 850W certificacion Gold.",
      precio: 139990,
      stock: 9,
      rank: 89
    },
    {
      vendedor: vendedor1,
      nombre: "LG UltraGear 27\" 240Hz",
      marca: "LG",
      categoria: "Monitor",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Monitor competitivo para esports.",
      precio: 329990,
      stock: 3,
      rank: 91
    },
    {
      vendedor: vendedor1,
      nombre: "Razer BlackWidow V4",
      marca: "Razer",
      categoria: "Perifericos",
      condicion: "usado",
      estado_publicacion: "activo",
      descripcion: "Teclado mecanico gamer con RGB.",
      precio: 119990,
      stock: 4,
      rank: 84
    },
    {
      vendedor: vendedor2,
      nombre: "AMD Radeon RX 7900 XTX",
      marca: "AMD",
      categoria: "GPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "GPU tope de gama para 4K.",
      precio: 1049990,
      stock: 2,
      rank: 96
    },
    {
      vendedor: vendedor2,
      nombre: "Intel Core i9-14900K",
      marca: "Intel",
      categoria: "CPU",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Procesador extremo para cargas pesadas.",
      precio: 589990,
      stock: 4,
      rank: 97
    },
    {
      vendedor: vendedor2,
      nombre: "MSI MAG Z790 Tomahawk",
      marca: "MSI",
      categoria: "Placa madre",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Placa robusta para Intel 14th gen.",
      precio: 249990,
      stock: 6,
      rank: 89
    },
    {
      vendedor: vendedor2,
      nombre: "DeepCool LS720",
      marca: "DeepCool",
      categoria: "Refrigeracion",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Refrigeracion liquida de alto rendimiento.",
      precio: 109990,
      stock: 7,
      rank: 85
    },
    {
      vendedor: vendedor2,
      nombre: "Western Digital Black 4TB",
      marca: "Western Digital",
      categoria: "Almacenamiento",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "SSD/HDD de gran capacidad para biblioteca.",
      precio: 189990,
      stock: 12,
      rank: 78
    },
    {
      vendedor: vendedor2,
      nombre: "Seasonic Focus GX 1000W",
      marca: "Seasonic",
      categoria: "Fuente de poder",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Fuente premium para equipos de alto consumo.",
      precio: 189990,
      stock: 5,
      rank: 87
    },
    {
      vendedor: vendedor2,
      nombre: "Samsung Odyssey Neo G9",
      marca: "Samsung",
      categoria: "Monitor",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Monitor ultra wide curvo de gama alta.",
      precio: 1299990,
      stock: 1,
      rank: 98
    },
    {
      vendedor: vendedor2,
      nombre: "Logitech G Pro X Superlight",
      marca: "Logitech",
      categoria: "Perifericos",
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Mouse ligero para juegos competitivos.",
      precio: 89990,
      stock: 10,
      rank: 86
    }
  ]

  productos = {}
  productos_data.each do |attrs|
    vendedor = attrs.delete(:vendedor)
    producto = Producto.find_or_initialize_by(vendedor: vendedor, nombre: attrs[:nombre])
    producto.assign_attributes(attrs)
    producto.publicado_at ||= Time.current
    producto.save!
    productos[producto.nombre] = producto
  end

  gpu = productos["NVIDIA RTX 4070 Super"]
  cpu = productos["AMD Ryzen 7 7800X3D"]
  ram = productos["Kingston Fury 32GB DDR5"]

  # CARRITO DE CLIENTE 1 Y COMPRA ------------------------------------
  carrito_activo = CarritoCompra.find_or_initialize_by(
    persona: cliente1,
    tipo: "carrito",
    estado: "activo"
  )
  carrito_activo.assign_attributes(
    metodo_entrega: "retiro",
    direccion: cliente1.direccion,
    costo_envio: 0,
    total: gpu.precio + cpu.precio
  )
  carrito_activo.save!

  [
    { producto: gpu, cantidad: 1, precio_unitario: gpu.precio },
    { producto: cpu, cantidad: 1, precio_unitario: cpu.precio }
  ].each do |item|
    citem = CarritoCompraItem.find_or_initialize_by(
      carrito_compra: carrito_activo,
      producto: item[:producto]
    )
    citem.assign_attributes(cantidad: item[:cantidad], precio_unitario: item[:precio_unitario])
    citem.save!
  end

  compra_realizada = CarritoCompra.find_or_initialize_by(
    persona: cliente1,
    tipo: "compra",
    numero_orden: "ORD-2026-0001"
  )
  compra_realizada.assign_attributes(
    estado: "pagada",
    fecha: Time.current - 2.days,
    metodo_entrega: "despacho",
    direccion: cliente1.direccion,
    costo_envio: 5990,
    total: gpu.precio + ram.precio + 5990
  )
  compra_realizada.save!

  # CREAR DETALLES PARA LA COMPRA REALIZADA
  [
    { producto: gpu, cantidad: 1, precio_unitario: gpu.precio },
    { producto: ram, cantidad: 1, precio_unitario: ram.precio }
  ].each do |d|
    detalle = DetalleCompra.find_or_initialize_by(carrito_compra: compra_realizada, producto: d[:producto])
    detalle.assign_attributes(cantidad: d[:cantidad], precio_unitario: d[:precio_unitario])
    detalle.save!
  end

  # CONFIGURACION DE PC CLIENTE 1 -------------------------------------------------

  config = ConfiguracionPc.find_or_initialize_by(persona: cliente1, nombre: "Setup 1440p")
  config.assign_attributes(
    descripcion: "Configuracion equilibrada para gaming 1440p",
    estado: "publicada"
  )
  config.save!

  [
    { producto: cpu, rol_componente: "CPU", cantidad: 1 },
    { producto: gpu, rol_componente: "GPU", cantidad: 1 },
    { producto: ram, rol_componente: "RAM", cantidad: 1 }
  ].each do |ci|
    item = ConfiguracionItem.find_or_initialize_by(
      configuracion_pc: config,
      producto: ci[:producto],
      rol_componente: ci[:rol_componente]
    )
    item.assign_attributes(cantidad: ci[:cantidad])
    item.save!
  end

  # JUEGOS Y REQUISITOS -----------------------------------------------------
  juegos_data = juegos_data = [
    {
      nombre: "Cyberpunk 2077",
      genero: "RPG",
      steam_app_id: 1091500,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-4690K", gpu_ref: "GTX 1060", ram_gb: 8, storage_gb: 150 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i7-9700", gpu_ref: "RTX 2060", ram_gb: 12, storage_gb: 150 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i7-10700", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 150 },
        { preset: "alto", resolucion: "1920x1080", fps_objetivo: 120, cpu_ref: "i5-13600K", gpu_ref: "RTX 4070", ram_gb: 16, storage_gb: 150 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i9-12900K", gpu_ref: "RTX 4080", ram_gb: 32, storage_gb: 150 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-13900K", gpu_ref: "RTX 4090", ram_gb: 32, storage_gb: 150 }
      ]
    },
    {
      nombre: "Elden Ring",
      genero: "RPG",
      steam_app_id: 1245620,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-8400", gpu_ref: "GTX 1060", ram_gb: 10, storage_gb: 60 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i5-10400", gpu_ref: "GTX 1660 Super", ram_gb: 12, storage_gb: 60 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i7-10700", gpu_ref: "RTX 2080", ram_gb: 16, storage_gb: 60 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-12700K", gpu_ref: "RTX 3080", ram_gb: 16, storage_gb: 60 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-13900K", gpu_ref: "RTX 4090", ram_gb: 32, storage_gb: 60 }
      ]
    },
    {
      nombre: "Star Wars Outlaws",
      genero: "Accion-Aventura",
      steam_app_id: 1381940,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-8400", gpu_ref: "GTX 1660", ram_gb: 16, storage_gb: 120 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i5-10400", gpu_ref: "RTX 2070", ram_gb: 16, storage_gb: 120 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "Ryzen 5 5600X", gpu_ref: "RTX 3060 Ti", ram_gb: 16, storage_gb: 120 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "Ryzen 7 5700X", gpu_ref: "RTX 3090", ram_gb: 32, storage_gb: 120 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-14900KS", gpu_ref: "RTX 4090", ram_gb: 48, storage_gb: 120 }
      ]
    },
    {
      nombre: "Black Myth: Wukong",
      genero: "RPG",
      steam_app_id: 2358720,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-8400", gpu_ref: "GTX 1060", ram_gb: 16, storage_gb: 130 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i7-9700K", gpu_ref: "RTX 2070", ram_gb: 16, storage_gb: 130 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-12400F", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 130 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i9-12900K", gpu_ref: "RTX 3090 Ti", ram_gb: 32, storage_gb: 130 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-14900K", gpu_ref: "RTX 4090", ram_gb: 48, storage_gb: 130 }
      ]
    },
    {
      nombre: "Dragon's Dogma 2",
      genero: "RPG",
      steam_app_id: 1559050,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "Ryzen 5 2600", gpu_ref: "GTX 1070", ram_gb: 16, storage_gb: 150 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "Ryzen 5 3600", gpu_ref: "RTX 2070", ram_gb: 16, storage_gb: 150 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "Ryzen 5 5600X", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 150 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "Ryzen 7 5800X3D", gpu_ref: "RTX 3080 Ti", ram_gb: 32, storage_gb: 150 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "Ryzen 9 7950X", gpu_ref: "RTX 4090", ram_gb: 48, storage_gb: 150 }
      ]
    },
    {
      nombre: "Final Fantasy XVI",
      genero: "RPG",
      steam_app_id: 2033200,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-8400", gpu_ref: "GTX 1660 Super", ram_gb: 16, storage_gb: 170 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i7-10700", gpu_ref: "RTX 2080", ram_gb: 16, storage_gb: 170 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "Ryzen 7 5700X", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 170 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i9-12900", gpu_ref: "RTX 3080 Ti", ram_gb: 32, storage_gb: 170 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-14900KS", gpu_ref: "RTX 4090", ram_gb: 48, storage_gb: 170 }
      ]
    },
    {
      nombre: "Counter-Strike 2",
      genero: "FPS",
      steam_app_id: 730,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 60, cpu_ref: "i3-4130", gpu_ref: "GTX 750 Ti", ram_gb: 8, storage_gb: 30 },
        { preset: "bajo", resolucion: "1280x720", fps_objetivo: 120, cpu_ref: "i3-10100", gpu_ref: "GTX 1050 Ti", ram_gb: 8, storage_gb: 30 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 144, cpu_ref: "i5-11400", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 30 },
        { preset: "alto", resolucion: "1920x1080", fps_objetivo: 240, cpu_ref: "Ryzen 5 7600X", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 30 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 144, cpu_ref: "i7-12700", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 30 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 144, cpu_ref: "Ryzen 7 7800X3D", gpu_ref: "RTX 4080", ram_gb: 32, storage_gb: 30 }
      ]
    },
    {
      nombre: "Helldivers 2",
      genero: "Co-op Shooter",
      steam_app_id: 553850,
      requisitos: [
        { preset: "bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-4690K", gpu_ref: "GTX 1050 Ti", ram_gb: 8, storage_gb: 100 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 45, cpu_ref: "i7-9700K", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 100 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i7-10700K", gpu_ref: "RTX 3060 Ti", ram_gb: 16, storage_gb: 100 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i9-12900K", gpu_ref: "RTX 4070", ram_gb: 32, storage_gb: 100 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "Ryzen 7 7800X3D", gpu_ref: "RTX 4080 Super", ram_gb: 32, storage_gb: 100 }
      ]
    },
    {
      nombre: "Baldur's Gate 3",
      genero: "RPG",
      steam_app_id: 1086940,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-4690", gpu_ref: "GTX 970", ram_gb: 8, storage_gb: 150 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i5-8400", gpu_ref: "GTX 1060", ram_gb: 8, storage_gb: 150 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-12400", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 150 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-13700K", gpu_ref: "RTX 4070 Ti", ram_gb: 32, storage_gb: 150 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-14900K", gpu_ref: "RTX 4090", ram_gb: 32, storage_gb: 150 }
      ]
    },
    {
      nombre: "Forza Horizon 5",
      genero: "Carreras",
      steam_app_id: 1551360,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i3-4170", gpu_ref: "GTX 970", ram_gb: 8, storage_gb: 110 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-8400", gpu_ref: "GTX 1070", ram_gb: 16, storage_gb: 110 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 120, cpu_ref: "Ryzen 5 5600X", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 110 },
        { preset: "medio", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "Ryzen 5 5600X", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 110 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 120, cpu_ref: "i7-12700K", gpu_ref: "RTX 4070", ram_gb: 16, storage_gb: 110 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "Ryzen 7 7700X", gpu_ref: "RTX 4080", ram_gb: 32, storage_gb: 110 }
      ]
    },
    {
      nombre: "Resident Evil 4 Remake",
      genero: "Survival Horror",
      steam_app_id: 2050650,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "Ryzen 3 1200", gpu_ref: "GTX 1050 Ti", ram_gb: 8, storage_gb: 50 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-8400", gpu_ref: "GTX 1060", ram_gb: 8, storage_gb: 50 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-12400", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 50 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-12700K", gpu_ref: "RTX 4070", ram_gb: 16, storage_gb: 50 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "Ryzen 7 7800X3D", gpu_ref: "RTX 4080", ram_gb: 32, storage_gb: 50 }
      ]
    },
    {
      nombre: "Hogwarts Legacy",
      genero: "RPG",
      steam_app_id: 990080,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-6600", gpu_ref: "GTX 960", ram_gb: 16, storage_gb: 85 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "Ryzen 5 3600", gpu_ref: "GTX 1070", ram_gb: 16, storage_gb: 85 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "Ryzen 7 5800X", gpu_ref: "RTX 3060 Ti", ram_gb: 16, storage_gb: 85 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "Ryzen 7 7800X3D", gpu_ref: "RTX 4070 Ti", ram_gb: 32, storage_gb: 85 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-13900K", gpu_ref: "RTX 4090", ram_gb: 32, storage_gb: 85 }
      ]
    },
    {
      nombre: "Palworld",
      genero: "Survival",
      steam_app_id: 1623730,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-4460", gpu_ref: "GTX 960", ram_gb: 8, storage_gb: 40 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i5-8400", gpu_ref: "GTX 1050 Ti", ram_gb: 8, storage_gb: 40 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-11400", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 40 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-12700K", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 40 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-13900K", gpu_ref: "RTX 4080", ram_gb: 32, storage_gb: 40 }
      ]
    },
    {
      nombre: "The Last of Us Part I",
      genero: "Accion-Aventura",
      steam_app_id: 1888930,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "Ryzen 5 1500X", gpu_ref: "GTX 970", ram_gb: 16, storage_gb: 100 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "Ryzen 5 2600", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 100 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "Ryzen 7 3700X", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 100 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "Ryzen 7 7800X3D", gpu_ref: "RTX 4070 Ti", ram_gb: 32, storage_gb: 100 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-13900K", gpu_ref: "RTX 4090", ram_gb: 32, storage_gb: 100 }
      ]
    },
    {
      nombre: "Assassin's Creed Mirage",
      genero: "Accion-Aventura",
      steam_app_id: 3035570,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-4460", gpu_ref: "GTX 1050 Ti", ram_gb: 8, storage_gb: 40 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i5-8400", gpu_ref: "RTX 2060", ram_gb: 8, storage_gb: 40 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-11400", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 40 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-12700K", gpu_ref: "RTX 4070", ram_gb: 16, storage_gb: 40 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-13900K", gpu_ref: "RTX 4080", ram_gb: 32, storage_gb: 40 }
      ]
    },
    {
      nombre: "Diablo IV",
      genero: "ARPG",
      steam_app_id: 2344520,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-2500K", gpu_ref: "GTX 660", ram_gb: 8, storage_gb: 90 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-8400", gpu_ref: "GTX 970", ram_gb: 8, storage_gb: 90 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-12400", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 90 },
        { preset: "alto", resolucion: "1920x1080", fps_objetivo: 144, cpu_ref: "i5-13600K", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 90 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-13700K", gpu_ref: "RTX 4070 Ti", ram_gb: 32, storage_gb: 90 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "Ryzen 9 7900X", gpu_ref: "RTX 4080", ram_gb: 32, storage_gb: 90 }
      ]
    },
    {
      nombre: "Apex Legends",
      genero: "Battle Royale",
      steam_app_id: 1172470,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 60, cpu_ref: "i3-6300", gpu_ref: "GT 640", ram_gb: 6, storage_gb: 75 },
        { preset: "bajo", resolucion: "1280x720", fps_objetivo: 60, cpu_ref: "i3-9100", gpu_ref: "GTX 1050 Ti", ram_gb: 8, storage_gb: 75 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 144, cpu_ref: "i5-10400", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 75 },
        { preset: "alto", resolucion: "1920x1080", fps_objetivo: 240, cpu_ref: "Ryzen 5 7600X", gpu_ref: "RTX 3060 Ti", ram_gb: 16, storage_gb: 75 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 144, cpu_ref: "i7-12700K", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 75 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 144, cpu_ref: "i9-13900K", gpu_ref: "RTX 4080", ram_gb: 32, storage_gb: 75 }
      ]
    },
    {
      nombre: "Microsoft Flight Simulator",
      genero: "Simulacion",
      steam_app_id: 1250410,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-4460", gpu_ref: "GTX 770", ram_gb: 8, storage_gb: 150 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "Ryzen 5 2600", gpu_ref: "GTX 1660", ram_gb: 16, storage_gb: 150 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "Ryzen 7 5800X", gpu_ref: "RTX 3060 Ti", ram_gb: 32, storage_gb: 150 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "Ryzen 9 7950X", gpu_ref: "RTX 4080", ram_gb: 64, storage_gb: 150 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-14900K", gpu_ref: "RTX 4090", ram_gb: 64, storage_gb: 150 }
      ]
    },
    {
      nombre: "Alan Wake 2",
      genero: "Survival Horror",
      steam_app_id: 1087100,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-7600K", gpu_ref: "GTX 1070", ram_gb: 16, storage_gb: 90 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i5-8400", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 90 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i7-10700", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 90 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-12700K", gpu_ref: "RTX 4070 Ti", ram_gb: 32, storage_gb: 90 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "Ryzen 7 7800X3D", gpu_ref: "RTX 4090", ram_gb: 32, storage_gb: 90 }
      ]
    },
    {
      nombre: "Red Dead Redemption 2",
      genero: "Accion-Aventura",
      steam_app_id: 1174180,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-2500K", gpu_ref: "GTX 770", ram_gb: 8, storage_gb: 150 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i5-2500K", gpu_ref: "GTX 770", ram_gb: 8, storage_gb: 150 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i7-4770K", gpu_ref: "GTX 1060", ram_gb: 12, storage_gb: 150 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-9700K", gpu_ref: "RTX 2070 Super", ram_gb: 16, storage_gb: 150 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i7-12700K", gpu_ref: "RTX 3080", ram_gb: 16, storage_gb: 150 }
      ]
    },
    {
      nombre: "The Witcher 3: Wild Hunt (Next-Gen)",
      genero: "RPG",
      steam_app_id: 292030,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-2500K", gpu_ref: "GTX 780", ram_gb: 8, storage_gb: 50 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i5-6600K", gpu_ref: "GTX 970", ram_gb: 8, storage_gb: 50 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-10400", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 50 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-11700K", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 50 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i5-13600K", gpu_ref: "RTX 4080", ram_gb: 16, storage_gb: 50 }
      ]
    },
    {
      nombre: "Tom Clancy's Rainbow Six Siege",
      genero: "FPS",
      steam_app_id: 359550,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 60, cpu_ref: "i3-560", gpu_ref: "GTX 460", ram_gb: 6, storage_gb: 85 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i3-560", gpu_ref: "GTX 460", ram_gb: 6, storage_gb: 85 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 144, cpu_ref: "i5-4690K", gpu_ref: "GTX 1060", ram_gb: 8, storage_gb: 85 },
        { preset: "alto", resolucion: "1920x1080", fps_objetivo: 240, cpu_ref: "Ryzen 5 5600X", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 85 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 144, cpu_ref: "i7-8700K", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 85 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 144, cpu_ref: "i5-13600K", gpu_ref: "RTX 3080", ram_gb: 16, storage_gb: 85 }
      ]
    },
    {
      nombre: "God of War",
      genero: "Accion-Aventura",
      steam_app_id: 1593500,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-2500K", gpu_ref: "GTX 960", ram_gb: 8, storage_gb: 70 },
        { preset: "bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-2500K", gpu_ref: "GTX 960", ram_gb: 8, storage_gb: 70 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-6600K", gpu_ref: "GTX 1060", ram_gb: 8, storage_gb: 70 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-7700K", gpu_ref: "RTX 2070", ram_gb: 16, storage_gb: 70 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i9-9900K", gpu_ref: "RTX 3080", ram_gb: 16, storage_gb: 70 }
      ]
    },
    {
      nombre: "Marvel's Spider-Man Remastered",
      genero: "Accion-Aventura",
      steam_app_id: 1817070,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i3-4160", gpu_ref: "GTX 950", ram_gb: 8, storage_gb: 75 },
        { preset: "bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i3-4160", gpu_ref: "GTX 950", ram_gb: 8, storage_gb: 75 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-4670", gpu_ref: "GTX 1060", ram_gb: 16, storage_gb: 75 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i5-11400", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 75 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i7-12700K", gpu_ref: "RTX 3080", ram_gb: 16, storage_gb: 75 }
      ]
    },
    {
      nombre: "Grand Theft Auto V",
      genero: "Mundo Abierto",
      steam_app_id: 271590,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "Core 2 Quad Q6600", gpu_ref: "9800 GT", ram_gb: 4, storage_gb: 110 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "Core 2 Quad Q6600", gpu_ref: "9800 GT", ram_gb: 4, storage_gb: 110 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-3470", gpu_ref: "GTX 660", ram_gb: 8, storage_gb: 110 },
        { preset: "alto", resolucion: "1920x1080", fps_objetivo: 144, cpu_ref: "i5-9400F", gpu_ref: "GTX 1660 Ti", ram_gb: 16, storage_gb: 110 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-4770K", gpu_ref: "GTX 1060", ram_gb: 16, storage_gb: 110 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "Ryzen 5 3600", gpu_ref: "RTX 2060 Super", ram_gb: 16, storage_gb: 110 }
      ]
    },
    {
      nombre: "Call of Duty: Modern Warfare III",
      genero: "FPS",
      steam_app_id: 2519060,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 60, cpu_ref: "i5-6600", gpu_ref: "GTX 960", ram_gb: 8, storage_gb: 150 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-6600", gpu_ref: "GTX 960", ram_gb: 8, storage_gb: 150 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 144, cpu_ref: "i7-6700K", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 150 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 144, cpu_ref: "i7-8700K", gpu_ref: "RTX 3080", ram_gb: 16, storage_gb: 150 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 144, cpu_ref: "Ryzen 7 7800X3D", gpu_ref: "RTX 4090", ram_gb: 32, storage_gb: 150 }
      ]
    },
    {
      nombre: "Dota 2",
      genero: "MOBA",
      steam_app_id: 570,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 60, cpu_ref: "Core 2 Duo E7400", gpu_ref: "HD 8670D", ram_gb: 4, storage_gb: 60 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i3-3220", gpu_ref: "GT 730", ram_gb: 4, storage_gb: 60 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 144, cpu_ref: "i5-4460", gpu_ref: "GTX 1050 Ti", ram_gb: 8, storage_gb: 60 },
        { preset: "alto", resolucion: "1920x1080", fps_objetivo: 240, cpu_ref: "Ryzen 5 5600X", gpu_ref: "RTX 3060", ram_gb: 16, storage_gb: 60 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 144, cpu_ref: "i5-9400F", gpu_ref: "GTX 1660 Ti", ram_gb: 16, storage_gb: 60 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 144, cpu_ref: "i5-12400", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 60 }
      ]
    },
    {
      nombre: "Sons Of The Forest",
      genero: "Survival",
      steam_app_id: 1326470,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 30, cpu_ref: "i5-4590", gpu_ref: "GTX 970", ram_gb: 8, storage_gb: 20 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 30, cpu_ref: "i5-8400", gpu_ref: "GTX 1060", ram_gb: 12, storage_gb: 20 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i7-8700K", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 20 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 60, cpu_ref: "i7-10700K", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 20 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 60, cpu_ref: "i5-13600K", gpu_ref: "RTX 4080", ram_gb: 32, storage_gb: 20 }
      ]
    },
    {
      nombre: "DOOM Eternal",
      genero: "FPS",
      steam_app_id: 782330,
      requisitos: [
        { preset: "muy_bajo", resolucion: "1280x720", fps_objetivo: 60, cpu_ref: "i5-3470", gpu_ref: "GTX 1050 Ti", ram_gb: 8, storage_gb: 80 },
        { preset: "bajo", resolucion: "1920x1080", fps_objetivo: 60, cpu_ref: "i5-3470", gpu_ref: "GTX 1050 Ti", ram_gb: 8, storage_gb: 80 },
        { preset: "medio", resolucion: "1920x1080", fps_objetivo: 144, cpu_ref: "i7-6700K", gpu_ref: "RTX 2060", ram_gb: 16, storage_gb: 80 },
        { preset: "alto", resolucion: "1920x1080", fps_objetivo: 240, cpu_ref: "i7-9700K", gpu_ref: "RTX 3060 Ti", ram_gb: 16, storage_gb: 80 },
        { preset: "alto", resolucion: "2560x1440", fps_objetivo: 144, cpu_ref: "i7-9700K", gpu_ref: "RTX 3070", ram_gb: 16, storage_gb: 80 },
        { preset: "ultra", resolucion: "3840x2160", fps_objetivo: 144, cpu_ref: "i7-12700K", gpu_ref: "RTX 4080", ram_gb: 16, storage_gb: 80 }
      ]
    },
    {
      "nombre": "Starfield",
      "genero": "RPG",
      "steam_app_id": 1716740,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1070", "ram_gb": 16, "storage_gb": 125 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "Ryzen 5 3600", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 125 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 5800X", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 125 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "i7-12700K", "gpu_ref": "RTX 3080", "ram_gb": 32, "storage_gb": 125 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-13900K", "gpu_ref": "RTX 4090", "ram_gb": 32, "storage_gb": 125 }
      ]
    },
    {
      "nombre": "Halo Infinite",
      "genero": "FPS",
      "steam_app_id": 1240440,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-4440", "gpu_ref": "GTX 1050 Ti", "ram_gb": 8, "storage_gb": 55 },
        { "preset": "bajo", "resolucion": "1280x720", "fps_objetivo": 60, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 55 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-10400", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 55 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 120, "cpu_ref": "i7-11700K", "gpu_ref": "RTX 3070", "ram_gb": 16, "storage_gb": 55 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "Ryzen 9 5900X", "gpu_ref": "RTX 3080 Ti", "ram_gb": 32, "storage_gb": 55 }
      ]
    },
    {
      "nombre": "F1 24",
      "genero": "Carreras",
      "steam_app_id": 2415730,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-6600", "gpu_ref": "GTX 1050 Ti", "ram_gb": 8, "storage_gb": 80 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "Ryzen 5 2600", "gpu_ref": "GTX 1660 Super", "ram_gb": 16, "storage_gb": 80 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 120, "cpu_ref": "Ryzen 5 5600X", "gpu_ref": "RTX 3060", "ram_gb": 16, "storage_gb": 80 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 120, "cpu_ref": "i7-12700K", "gpu_ref": "RTX 4070", "ram_gb": 16, "storage_gb": 80 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 7800X3D", "gpu_ref": "RTX 4080", "ram_gb": 32, "storage_gb": 80 }
      ]
    },
    {
      "nombre": "Dead Space Remake",
      "genero": "Survival Horror",
      "steam_app_id": 1693980,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-8600", "gpu_ref": "GTX 1070", "ram_gb": 16, "storage_gb": 50 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "i5-10400", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 50 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i7-10700", "gpu_ref": "RTX 3070", "ram_gb": 16, "storage_gb": 50 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "i7-12700K", "gpu_ref": "RTX 3080", "ram_gb": 16, "storage_gb": 50 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-13900K", "gpu_ref": "RTX 4090", "ram_gb": 32, "storage_gb": 50 }
      ]
    },
    {
      "nombre": "Company of Heroes 3",
      "genero": "Estrategia",
      "steam_app_id": 1677280,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-6600", "gpu_ref": "GTX 970", "ram_gb": 8, "storage_gb": 85 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1060", "ram_gb": 12, "storage_gb": 85 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "Ryzen 5 5600X", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 85 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "i7-12700K", "gpu_ref": "RTX 3070 Ti", "ram_gb": 16, "storage_gb": 85 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "Ryzen 9 7950X", "gpu_ref": "RTX 4080", "ram_gb": 32, "storage_gb": 85 }
      ]
    },
    {
      "nombre": "Remnant II",
      "genero": "Accion RPG",
      "steam_app_id": 1282100,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-7600", "gpu_ref": "GTX 1650", "ram_gb": 16, "storage_gb": 80 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "i5-10400", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 80 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 5800X", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 80 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "i7-13700K", "gpu_ref": "RTX 4070 Ti", "ram_gb": 32, "storage_gb": 80 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-14900K", "gpu_ref": "RTX 4090", "ram_gb": 32, "storage_gb": 80 }
      ]
    },
    {
      "nombre": "Mortal Kombat 1",
      "genero": "Peleas",
      "steam_app_id": 1971870,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-6600", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 100 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-8400", "gpu_ref": "RTX 2060", "ram_gb": 8, "storage_gb": 100 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-11400", "gpu_ref": "RTX 3060", "ram_gb": 16, "storage_gb": 100 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 5800X3D", "gpu_ref": "RTX 3070", "ram_gb": 16, "storage_gb": 100 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i7-13700K", "gpu_ref": "RTX 4080", "ram_gb": 32, "storage_gb": 100 }
      ]
    },
    {
      "nombre": "Street Fighter 6",
      "genero": "Peleas",
      "steam_app_id": 1364780,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-7500", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 60 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1660 Super", "ram_gb": 16, "storage_gb": 60 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "Ryzen 5 5600X", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 60 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 120, "cpu_ref": "i7-12700K", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 60 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-13900K", "gpu_ref": "RTX 3080", "ram_gb": 16, "storage_gb": 60 }
      ]
    },
    {
      "nombre": "Tekken 8",
      "genero": "Peleas",
      "steam_app_id": 1778820,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-6600", "gpu_ref": "GTX 1050 Ti", "ram_gb": 8, "storage_gb": 80 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i7-8700", "gpu_ref": "GTX 1070", "ram_gb": 16, "storage_gb": 80 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-12400", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 80 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 120, "cpu_ref": "Ryzen 7 5800X", "gpu_ref": "RTX 3070", "ram_gb": 16, "storage_gb": 80 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-14900K", "gpu_ref": "RTX 4080", "ram_gb": 32, "storage_gb": 80 }
      ]
    },
    {
      "nombre": "Lies of P",
      "genero": "RPG",
      "steam_app_id": 1627720,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "Ryzen 3 1200", "gpu_ref": "GTX 960", "ram_gb": 8, "storage_gb": 50 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "i5-6500", "gpu_ref": "GTX 1050 Ti", "ram_gb": 8, "storage_gb": 50 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-10400", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 50 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "i7-11700K", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 50 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 7800X3D", "gpu_ref": "RTX 4070 Ti", "ram_gb": 32, "storage_gb": 50 }
      ]
    },
    {
      "nombre": "Armored Core VI: Fires of Rubicon",
      "genero": "Accion",
      "steam_app_id": 1888160,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1050 Ti", "ram_gb": 12, "storage_gb": 65 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "i5-10400", "gpu_ref": "GTX 1660", "ram_gb": 12, "storage_gb": 65 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "Ryzen 5 5600X", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 65 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "i7-12700K", "gpu_ref": "RTX 3070", "ram_gb": 16, "storage_gb": 65 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-13900K", "gpu_ref": "RTX 4080", "ram_gb": 32, "storage_gb": 65 }
      ]
    },
    {
      "nombre": "Total War: Pharaoh",
      "genero": "Estrategia",
      "steam_app_id": 1941860,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-6600", "gpu_ref": "GTX 960", "ram_gb": 8, "storage_gb": 120 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 120 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "Ryzen 5 5600X", "gpu_ref": "RTX 2060 Super", "ram_gb": 16, "storage_gb": 120 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "i7-12700K", "gpu_ref": "RTX 3070", "ram_gb": 16, "storage_gb": 120 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-13900K", "gpu_ref": "RTX 4090", "ram_gb": 32, "storage_gb": 120 }
      ]
    },
    {
      "nombre": "Payday 3",
      "genero": "FPS",
      "steam_app_id": 1272080,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-6600", "gpu_ref": "GTX 960", "ram_gb": 8, "storage_gb": 100 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 100 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i7-10700", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 100 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 120, "cpu_ref": "Ryzen 7 5800X3D", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 100 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-13900K", "gpu_ref": "RTX 3080", "ram_gb": 32, "storage_gb": 100 }
      ]
    },
    {
      "nombre": "Avatar: Frontiers of Pandora",
      "genero": "Accion-Aventura",
      "steam_app_id": 2546380,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "Ryzen 5 3600", "gpu_ref": "GTX 1070", "ram_gb": 16, "storage_gb": 90 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "Ryzen 5 5600X", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 90 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 5800X", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 90 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "Ryzen 9 7900X", "gpu_ref": "RTX 3080 Ti", "ram_gb": 32, "storage_gb": 90 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 7800X3D", "gpu_ref": "RTX 4090", "ram_gb": 32, "storage_gb": 90 }
      ]
    },
    {
      "nombre": "Warhammer 40,000: Space Marine 2",
      "genero": "Accion",
      "steam_app_id": 2183900,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 110 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "i5-10400", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 110 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 5700X", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 110 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "i7-13700K", "gpu_ref": "RTX 3070 Ti", "ram_gb": 32, "storage_gb": 110 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-14900KS", "gpu_ref": "RTX 4090", "ram_gb": 32, "storage_gb": 110 }
      ]
    },
    {
      "nombre": "EA Sports FC 24",
      "genero": "Deportes",
      "steam_app_id": 2195250,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-6600", "gpu_ref": "GTX 1050 Ti", "ram_gb": 8, "storage_gb": 100 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 100 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-11400", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 100 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 120, "cpu_ref": "Ryzen 5 5600X", "gpu_ref": "RTX 3060", "ram_gb": 16, "storage_gb": 100 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i7-12700K", "gpu_ref": "RTX 3070", "ram_gb": 16, "storage_gb": 100 }
      ]
    },
    {
      "nombre": "Rust",
      "genero": "Survival",
      "steam_app_id": 252490,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-4460", "gpu_ref": "GTX 980", "ram_gb": 8, "storage_gb": 25 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "i7-4770K", "gpu_ref": "GTX 1060", "ram_gb": 10, "storage_gb": 25 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-10400", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 25 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "i7-11700K", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 25 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 5800X3D", "gpu_ref": "RTX 3080", "ram_gb": 32, "storage_gb": 25 }
      ]
    },
    {
      "nombre": "Warframe",
      "genero": "MMO",
      "steam_app_id": 230410,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "Core 2 Duo E6400", "gpu_ref": "GT 630", "ram_gb": 4, "storage_gb": 50 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-2500K", "gpu_ref": "GTX 660", "ram_gb": 8, "storage_gb": 50 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 144, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 50 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 144, "cpu_ref": "i5-11400", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 50 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "Ryzen 7 5800X", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 50 }
      ]
    },
    {
      "nombre": "Destiny 2",
      "genero": "FPS",
      "steam_app_id": 1085660,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-2400", "gpu_ref": "GTX 660", "ram_gb": 6, "storage_gb": 105 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-7400", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 105 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 144, "cpu_ref": "i5-10400F", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 105 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 144, "cpu_ref": "i7-10700K", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 105 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i9-12900K", "gpu_ref": "RTX 3080", "ram_gb": 32, "storage_gb": 105 }
      ]
    },
    {
      "nombre": "Valheim",
      "genero": "Survival",
      "steam_app_id": 892970,
      "requisitos": [
        { "preset": "muy_bajo", "resolucion": "1280x720", "fps_objetivo": 30, "cpu_ref": "i5-2500K", "gpu_ref": "GTX 960", "ram_gb": 8, "storage_gb": 2 },
        { "preset": "bajo", "resolucion": "1920x1080", "fps_objetivo": 30, "cpu_ref": "i5-6500", "gpu_ref": "GTX 970", "ram_gb": 8, "storage_gb": 2 },
        { "preset": "medio", "resolucion": "1920x1080", "fps_objetivo": 60, "cpu_ref": "i5-8400", "gpu_ref": "GTX 1060", "ram_gb": 8, "storage_gb": 2 },
        { "preset": "alto", "resolucion": "2560x1440", "fps_objetivo": 60, "cpu_ref": "Ryzen 5 5600X", "gpu_ref": "RTX 2060", "ram_gb": 16, "storage_gb": 2 },
        { "preset": "ultra", "resolucion": "3840x2160", "fps_objetivo": 60, "cpu_ref": "i7-12700K", "gpu_ref": "RTX 3060 Ti", "ram_gb": 16, "storage_gb": 2 }
      ]
    }
  ]

  juegos_map = {}
  juegos_data.each do |juego_attrs|
    requisitos = juego_attrs.delete(:requisitos)
    juego = Juego.find_or_initialize_by(nombre: juego_attrs[:nombre])
    juego.assign_attributes(juego_attrs)
    juego.save!
    juegos_map[juego.nombre] = juego

    requisitos.each do |req_attrs|
      req = RequisitoJuego.find_or_initialize_by(
        juego: juego,
        preset: req_attrs[:preset],
        resolucion: req_attrs[:resolucion]
      )
      req.assign_attributes(
        fps_objetivo: req_attrs[:fps_objetivo],
        cpu_referencia: req_attrs[:cpu_ref],
        gpu_referencia: req_attrs[:gpu_ref],
        ram_gb: req_attrs[:ram_gb],
        storage_gb: req_attrs[:storage_gb]
      )
      req.save!
    end
  end

  # IMPORTACIÓN DE STEAM (NOSE FUNCIONA TDOAVIA QUIZAS ESTO CAUSE ERROR) ---------------------
  # !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

  juego_cyberpunk = juegos_map["Cyberpunk 2077"]

  imp = ImportacionSteam.find_or_initialize_by(juego: juego_cyberpunk, url: "https://store.steampowered.com/app/1091500")
  imp.assign_attributes(estado: "completada", raw_payload: { fuente: "seed" }.to_json)
  imp.save!


  # RECOMENDACIONES BASADAS EN REQUISITOS ------------------------------
  juegos_ids = juegos_map.values.map(&:id)
  requisitos = RequisitoJuego.includes(:juego).where(juego_id: juegos_ids)
  requisito_keys = requisitos.map { |req| [ req.juego_id, req.preset, req.resolucion, req.fps_objetivo ] }

  Recomendacion.where(juego_id: juegos_ids).find_each do |rec|
    next if requisito_keys.include?([ rec.juego_id, rec.preset, rec.resolucion, rec.fps_objetivo ])

    rec.destroy!
  end

  marca_cpu = lambda do |ref|
    ref = ref.to_s.downcase
    return "AMD" if ref.include?("ryzen")
    return "Intel" if ref.include?("i")

    "Generico"
  end

  marca_gpu = lambda do |ref|
    ref = ref.to_s.downcase
    return "NVIDIA" if ref.include?("rtx") || ref.include?("gtx")
    return "AMD" if ref.include?("rx")
    return "Intel" if ref.include?("arc")

    "Generico"
  end

  buscar_o_crear_producto = lambda do |categoria, ref, nombre, marca|
    return nil if ref.blank?

    producto = Producto.where(categoria: categoria, estado_publicacion: "activo")
                      .where("nombre ILIKE ?", "%#{ref}%")
                      .order(rank: :desc)
                      .first
    return producto if producto

    producto = Producto.find_or_initialize_by(vendedor: vendedor1, nombre: nombre)
    producto.assign_attributes(
      marca: marca,
      categoria: categoria,
      condicion: "nuevo",
      estado_publicacion: "activo",
      descripcion: "Producto generado desde requisitos minimos.",
      precio: 0,
      stock: 0,
      rank: 10
    )
    producto.publicado_at ||= Time.current
    producto.save!
    producto
  end

  # SSDs reales para reemplazar almacenamientos genéricos
  ssds_512gb = [
    { nombre: "Kingston KC3000 512GB", marca: "Kingston", descripcion: "SSD NVMe PCIe 4.0 de 512GB con excelente rendimiento", precio: 49990 },
    { nombre: "Samsung 980 PRO 512GB", marca: "Samsung", descripcion: "SSD NVMe PCIe 4.0 de 512GB flagship de Samsung", precio: 59990 },
    { nombre: "WD Blue SN570 500GB", marca: "Western Digital", descripcion: "SSD NVMe PCIe 4.0 de 500GB con buena relación precio/rendimiento", precio: 45990 },
    { nombre: "Crucial P3 500GB", marca: "Crucial", descripcion: "SSD NVMe PCIe 3.0 de 500GB económico y confiable", precio: 34990 },
    { nombre: "ADATA XPG GAMMIX S50 Lite 512GB", marca: "ADATA XPG", descripcion: "SSD NVMe PCIe 4.0 de 512GB con buen rendimiento", precio: 48990 },
    { nombre: "PNY CS3030 500GB", marca: "PNY", descripcion: "SSD NVMe PCIe 3.0 de 500GB económico", precio: 32990 },
    { nombre: "Team Group T-Force Delta RGB 512GB", marca: "Team Group", descripcion: "SSD NVMe PCIe 4.0 de 512GB con RGB", precio: 47990 },
    { nombre: "Silicon Power P41 512GB", marca: "Silicon Power", descripcion: "SSD NVMe PCIe 4.0 de 512GB de buena calidad", precio: 44990 },
    { nombre: "Lexar NM610 512GB", marca: "Lexar", descripcion: "SSD NVMe PCIe 4.0 de 512GB con excelente velocidad", precio: 52990 },
    { nombre: "Gigabyte M32U 512GB", marca: "Gigabyte", descripcion: "SSD NVMe PCIe 4.0 de 512GB de confianza", precio: 46990 }
  ]

  ssds_1tb = [
    { nombre: "Kingston NV2 1000GB", marca: "Kingston", descripcion: "SSD NVMe PCIe 4.0 de 1TB económico y rápido", precio: 84990 },
    { nombre: "Samsung 990 PRO 1024GB", marca: "Samsung", descripcion: "SSD NVMe PCIe 4.0 de 1TB flagship con máximo rendimiento", precio: 119990 },
    { nombre: "WD Black SN850X 1000GB", marca: "Western Digital", descripcion: "SSD NVMe PCIe 4.0 de 1TB de alto rendimiento", precio: 99990 },
    { nombre: "Crucial P5 Plus 1000GB", marca: "Crucial", descripcion: "SSD NVMe PCIe 4.0 de 1TB con buen desempeño", precio: 89990 },
    { nombre: "ADATA XPG SX8200 Pro 1024GB", marca: "ADATA XPG", descripcion: "SSD NVMe PCIe 4.0 de 1TB con excelente velocidad", precio: 109990 },
    { nombre: "PNY CS3030 1000GB", marca: "PNY", descripcion: "SSD NVMe PCIe 3.0 de 1TB económico", precio: 72990 },
    { nombre: "Team Group T-Force Vulcan 1000GB", marca: "Team Group", descripcion: "SSD NVMe PCIe 4.0 de 1TB robusto", precio: 87990 },
    { nombre: "Silicon Power P41 1000GB", marca: "Silicon Power", descripcion: "SSD NVMe PCIe 4.0 de 1TB de calidad", precio: 94990 },
    { nombre: "Lexar NM790 1000GB", marca: "Lexar", descripcion: "SSD NVMe PCIe 5.0 de 1TB de última generación", precio: 124990 },
    { nombre: "Corsair MP40 1000GB", marca: "Corsair", descripcion: "SSD NVMe PCIe 4.0 de 1TB confiable y rápido", precio: 104990 }
  ]

  ssd_index_512 = 0
  ssd_index_1tb = 0

  # Función para obtener SSD alternado
  get_next_ssd = lambda do |storage_gb|
    if storage_gb < 100
      ssd = ssds_512gb[ssd_index_512 % ssds_512gb.length]
      ssd_index_512 += 1
      ssd
    else
      ssd = ssds_1tb[ssd_index_1tb % ssds_1tb.length]
      ssd_index_1tb += 1
      ssd
    end
  end

  requisitos.each do |req|
    recomendacion = Recomendacion.find_or_initialize_by(
      juego: req.juego,
      preset: req.preset,
      resolucion: req.resolucion,
      fps_objetivo: req.fps_objetivo
    )
    recomendacion.persona = nil
    recomendacion.save!

    recomendacion.recomendacion_items.delete_all

    cpu_ref = req.cpu_referencia.to_s.strip
    gpu_ref = req.gpu_referencia.to_s.strip
    ram_ref = req.ram_gb ? "#{req.ram_gb}GB" : nil
    storage_ref = req.storage_gb ? "#{req.storage_gb}GB" : nil

    items = []
    cpu_producto = buscar_o_crear_producto.call("CPU", cpu_ref, "CPU #{cpu_ref}", marca_cpu.call(cpu_ref))
    gpu_producto = buscar_o_crear_producto.call("GPU", gpu_ref, "GPU #{gpu_ref}", marca_gpu.call(gpu_ref))
    ram_producto = buscar_o_crear_producto.call("RAM", ram_ref, "RAM #{ram_ref}", "Generico")

    # Usar SSD real basado en almacenamiento requerido
    ssd_info = get_next_ssd.call(req.storage_gb)
    storage_producto = Producto.where(categoria: "Almacenamiento", estado_publicacion: "activo")
                                .where("nombre ILIKE ?", "%#{ssd_info[:nombre]}%")
                                .order(rank: :desc)
                                .first

    unless storage_producto
      storage_producto = Producto.find_or_initialize_by(vendedor: vendedor1, nombre: ssd_info[:nombre])
      storage_producto.assign_attributes(
        marca: ssd_info[:marca],
        categoria: "Almacenamiento",
        condicion: "nuevo",
        estado_publicacion: "activo",
        descripcion: ssd_info[:descripcion],
        precio: ssd_info[:precio],
        stock: 0,
        rank: 10
      )
      storage_producto.publicado_at ||= Time.current
      storage_producto.save!
    end

    items << { tipo: "cpu", producto: cpu_producto, razon: "CPU requerida: #{cpu_ref}." } if cpu_producto
    items << { tipo: "gpu", producto: gpu_producto, razon: "GPU requerida: #{gpu_ref}." } if gpu_producto
    items << { tipo: "ram", producto: ram_producto, razon: "RAM requerida: #{ram_ref}." } if ram_producto
    items << { tipo: "storage", producto: storage_producto, razon: "SSD recomendado para #{req.storage_gb}GB requeridos: #{ssd_info[:nombre]}." } if storage_producto

    items.each do |item_cfg|
      rec_item = RecomendacionItem.find_or_initialize_by(
        recomendacion: recomendacion,
        producto: item_cfg[:producto],
        tipo: item_cfg[:tipo]
      )
      rec_item.assign_attributes(razon: item_cfg[:razon])
      rec_item.save!
    end
  end

  placeholder_desc = "Producto generado desde requisitos minimos."
  precios_por_categoria = {
    "CPU" => 199990,
    "GPU" => 349990,
    "RAM" => 59990,
    "Almacenamiento" => 79990
  }
  precios_mediana = {}

  Producto.where(descripcion: placeholder_desc).find_each do |producto|
    categoria = producto.categoria
    precios_mediana[categoria] ||= begin
      precios = Producto.where(categoria: categoria, estado_publicacion: "activo")
                        .where.not(descripcion: placeholder_desc)
                        .where("precio > 0")
                        .order(:precio)
                        .pluck(:precio)
      precios.any? ? precios[precios.length / 2] : (precios_por_categoria[categoria] || 99990)
    end

    ref = producto.nombre.sub(/\A#{Regexp.escape(categoria)}\s*/i, "").strip
    descripcion = case categoria
    when "CPU"
                    "CPU #{ref} recomendada para cumplir los requisitos minimos del juego."
    when "GPU"
                    "GPU #{ref} recomendada para cumplir los requisitos minimos del juego."
    when "RAM"
                    "Memoria RAM #{ref} recomendada para cumplir los requisitos minimos del juego."
    when "Almacenamiento"
                    "Almacenamiento #{ref} requerido para cumplir los requisitos minimos del juego."
    else
                    "Producto recomendado para cumplir los requisitos minimos del juego."
    end

    producto.assign_attributes(
      vendedor: producto.vendedor || vendedor1,
      descripcion: descripcion,
      precio: precios_mediana[categoria],
      stock: rand(1..12)
    )
    producto.publicado_at ||= Time.current
    producto.save!
  end

  Producto.where(stock: 0).find_each do |producto|
    producto.update!(stock: 10)
  end

  # Actualizar precios de SSDs existentes que tienen precio 0
  precios_ssd = {}
  (ssds_512gb + ssds_1tb).each do |ssd|
    precios_ssd[ssd[:nombre].downcase] = ssd[:precio]
  end

  Producto.where(categoria: "Almacenamiento", estado_publicacion: "activo").find_each do |producto|
    if producto.precio == 0 && precios_ssd.key?(producto.nombre.downcase)
      nuevo_precio = precios_ssd[producto.nombre.downcase]
      producto.update!(precio: nuevo_precio)
    end
  end

  # CONVERSACIÓN ENTRE C1 Y V1 -------------------------------
  conversacion = Conversacion.find_or_initialize_by(
    comprador: cliente1,
    vendedor: vendedor1,
    producto: gpu,
    carrito_compra_id: compra_realizada.id
  )
  conversacion.save!

  if conversacion.mensajes.none?
    Mensaje.create!(
      conversacion: conversacion,
      emisor: cliente1,
      contenido: "Hola, la GPU incluye garantia?"
    )
    Mensaje.create!(
      conversacion: conversacion,
      emisor: vendedor1,
      contenido: "Si, tiene garantia de 12 meses con boleta."
    )
  end

  # NOTIFICACIONES PARA V1 POR CONSULTA NUEVA ------------------------------
  notif = Notificacion.find_or_initialize_by(persona: vendedor1, tipo: "nueva_consulta")
  notif.assign_attributes(
    leida: false,
    data: { conversacion_id: conversacion.id, mensaje: "Tienes una consulta nueva" }
  )
  notif.save!

  # RESENIAS DE C1 PARA LA PLATAFORMA Y PARA V1
  rp = ResenaPlataforma.find_or_initialize_by(persona: cliente1)
  rp.assign_attributes(
    calificacion: 5,
    comentario: "Marketplace rapido y facil de usar para armar un PC."
  )
  rp.save!

  rv = ResenaVendedor.find_or_initialize_by(comprador: cliente1, carrito_compra_id: compra_realizada.id)
  rv.assign_attributes(
    vendedor: vendedor1,
    conversacion: conversacion,
    calificacion: 5,
    comentario: "Entrega rapida y producto en excelente estado."
  )
  rv.save!
end

puts "Seeds listos"
puts "Personas: #{Persona.count}"
puts "Roles: #{Role.count}"
puts "Productos: #{Producto.count}"
puts "CarritoCompra: #{CarritoCompra.count}"
puts "DetalleCompra: #{DetalleCompra.count}"
puts "Juegos: #{Juego.count}"
puts "Recomendaciones: #{Recomendacion.count}"
puts "Conversaciones: #{Conversacion.count}"
puts "Mensajes: #{Mensaje.count}"
puts "Notificaciones: #{Notificacion.count}"
puts "ResenasVendedor: #{ResenaVendedor.count}"
puts "ResenasPlataforma: #{ResenaPlataforma.count}"
