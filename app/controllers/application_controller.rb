class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    permitted_profile_keys = %i[
      nombres
      apellidos
      username
      correo_electronico
      numero_telefonico
      direccion
      rut
      biografia
      ciudad
      sitio_web
      steam_account_id
      imagen_perfil
    ]

    devise_parameter_sanitizer.permit(:sign_up, keys: permitted_profile_keys)
    devise_parameter_sanitizer.permit(:account_update, keys: permitted_profile_keys)
  end
end