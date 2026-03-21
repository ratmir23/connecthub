class UsersController < ApplicationController
  def index
    @users = User.all
  end

  def show
    @user = User.find(params[:id])
  end

  def search
    if params[:q].present?
      @users = User.search(params[:q])
      @query = params[:q]
    else
      @users = []
    end
  end
end
