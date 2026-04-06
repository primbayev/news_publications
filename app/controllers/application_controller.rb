class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  before_action :set_csrf_cookie
  before_action :authenticate_user!

  include Pundit::Authorization

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  private
    def set_csrf_cookie
      cookies['CSRF-TOKEN'] = form_authenticity_token
    end

    def user_not_authorized
      flash[:alert] = "Вы не авторизованы для выполнения этого действия."
      redirect_to(request.referrer || root_path)
    end
end
