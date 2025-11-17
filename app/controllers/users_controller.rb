class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!, only: %i[ destroy ]
  before_action :set_user, only: %i[ destroy follow unfollow ] 

  def index
    @users = User.all
  end

  def destroy
    @user.destroy
    redirect_to users_path, notice: "User deleted successfully"
  end

  def authorize_admin!
    redirect_to root_path, alert: "Access denied." unless current_user&.admin?
  end

  def follow
    current_user.follow(@user)
    redirect_back fallback_location: users_path
  end

  def unfollow
    current_user.unfollow(@user)
    redirect_back fallback_location: users_path
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

end
