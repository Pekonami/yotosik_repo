module Admin
  class BaseController < ApplicationController
    before_action :authenticate_persona!
    before_action :require_admin!

    private

    def require_admin!
      return if current_persona&.administrador?

      redirect_to root_path, alert: t("reclamos.admin_required")
    end
  end
end
