class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :authenticate_user!
  # before_action :authorize_manager!, only: [:new, :create, :edit, :update, :destroy]


  def authorize_manager!
    unless current_user.manager?
      redirect_to root_path, alert: "You don't have permission to perform this action."
    end
  end
end
