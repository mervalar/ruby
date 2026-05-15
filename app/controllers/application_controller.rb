class ApplicationController < ActionController::Base
  before_action :authenticate_user!

  def require_game_master!
    redirect_to root_path, alert: "Access denied." unless current_user&.master?
  end
end
