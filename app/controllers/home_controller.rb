class HomeController < ApplicationController
  skip_before_action :authenticate_user!, only: [:index]

  def index
    @characters = current_user&.characters || []
  end
end
