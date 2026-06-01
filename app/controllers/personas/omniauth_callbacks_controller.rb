module Personas
  class OmniauthCallbacksController < Devise::OmniauthCallbacksController
    def steam
      @persona = Persona.from_steam_auth(request.env["omniauth.auth"])

      sign_in_and_redirect @persona, event: :authentication
      set_flash_message(:notice, :success, kind: "Steam") if is_navigational_format?
    rescue StandardError => e
      Rails.logger.error("Steam auth failed: #{e.class}: #{e.message}")
      redirect_to new_persona_session_path, alert: "No se pudo iniciar sesión con Steam: #{e.message}"
    end

    def failure
      error = request.env["omniauth.error"]
      message = request.env["omniauth.error.type"].presence || error&.message.presence || "desconocido"
      Rails.logger.warn("Steam auth failure: #{message}")
      if message.to_s.include?("authenticity_error")
        redirect_to new_persona_session_path, 
                    alert: "La autenticación con Steam falló por CSRF/authenticity_error. Verifica que el login se inicie con POST y que la sesión/cookies no estén corruptas."
      else
        redirect_to new_persona_session_path, alert: "La autenticación con Steam fue cancelada o falló: #{message}."
      end
    end
  end
end