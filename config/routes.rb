Rails.application.routes.draw do
  devise_for :personas, controllers: { omniauth_callbacks: "personas/omniauth_callbacks" }

    get "u/:username", to: "perfiles#show", as: :perfil_publico,
      constraints: { username: /[^\/]+/ }, format: false
    get "u/:username/calificaciones", to: "perfiles#calificaciones", as: :perfil_calificaciones,
      constraints: { username: /[^\/]+/ }, format: false

  get "catalogo", to: "catalogo#index"
  resources :categorias, only: [ :index, :show ]
  resources :productos, only: [ :index, :show, :edit, :update, :destroy ]
  resources :juegos, only: [ :index, :show ]
  post "juegos/sincronizar_steam", to: "juegos#sync_steam_library", as: :sincronizar_steam_juegos
  resource :perfil_publico, only: [ :edit, :update ], controller: "perfil_publico"
  resources :reclamos, only: [ :new, :create, :index, :show ]

  get "mis_solicitudes", to: "solicitudes#index"
  get "menu_vendedor", to: "menu_vendedor#show"
  post "menu_vendedor/productos", to: "menu_vendedor#crear_producto", as: :crear_producto_menu_vendedor
  patch "menu_vendedor/productos/:id/stock", to: "menu_vendedor#actualizar_stock", as: :actualizar_stock_menu_vendedor
  patch "menu_vendedor/solicitudes/:id/aceptar", to: "menu_vendedor#aceptar_solicitud", 
as: :aceptar_solicitud_menu_vendedor
  patch "menu_vendedor/solicitudes/:id/rechazar", to: "menu_vendedor#rechazar_solicitud", 
as: :rechazar_solicitud_menu_vendedor
  resource :carrito, only: [ :show ] do
    post :solicitar_compra
  end
  resources :carrito_items, only: [ :create, :update, :destroy ]
  resources :conversaciones, only: [ :index, :show, :create ] do
    resources :mensajes, only: [ :create ]
    resources :resenas_vendedor, only: [ :create, :destroy ]
  end

  namespace :admin do
    root "dashboard#index"
    resources :reclamos, only: [ :index, :show, :update ]
    resources :productos, only: [ :index, :new, :create, :edit, :update, :destroy ]
    resources :personas, path: "usuarios", only: [ :index, :edit, :update ]
    resources :juegos, only: [ :index, :new, :create, :edit, :update, :destroy ]
  end

  post "conversaciones/ventas/:detalle_compra_id", to: "conversaciones#create_desde_venta", 
as: :conversacion_desde_venta

  root "home#index"
  get "home/index"
  resources :productos do
    resources :resenas_producto, only: [ :create, :destroy ]
  end

  namespace :admin do
    resources :resenas_producto, only: [ :index, :update, :destroy ]
  end
end
