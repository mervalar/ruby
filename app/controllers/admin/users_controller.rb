class Admin::UsersController < Admin::BaseController
  def index
    @users = User.all.includes(:characters)
  end

  def update
    @user = User.find(params[:id])
    @user.update(role: params[:user][:role])
    redirect_to admin_users_path, notice: "User role updated."
  end
end
