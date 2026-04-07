class UsersController < ApplicationController
  include Pundit::Authorization

  before_action :set_user, only: %i[ show edit update destroy ]

  def index
    @users = User.all
    authorize @users
  end

  def new
    @user = User.new

  end

  def create
    @user = User.new(user_params)
    authorize @user

    if @user.save
      redirect_to show_user_path(@user), notice: "User was successfully created."
    else
      render :new
    end
  end

  def show
    authorize @user
  end

  def edit
  end

  def update
    authorize @user

    if @user.update(user_params)
      redirect_to show_user_path(@user), notice: "User was successfully updated."
    else
      render :edit
    end
  end

  def destroy
    authorize @user
    @user.destroy!

    redirect_to all_users_path, notice: "User was successfully deleted."
  end

  private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:email, :password, :password_confirmation, :role)
    end
end
