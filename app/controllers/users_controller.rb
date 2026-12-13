class UsersController < ApplicationController
  # Security: most actions require login, some are admin-only
  before_action :require_login, except: [:new, :create]
  before_action :require_admin!, only: [:index, :destroy]
  before_action :set_user, only: [:show, :edit, :update, :destroy]
  before_action :authorize_self_or_admin!, only: [:show, :edit, :update]

  # List all users (admin only)
  def index; @users = User.order(:first_name); end
  
  # Show user profile
  def show; end
  
  # New user registration form
  def new; @user = User.new; end
  
  # Edit user profile form
  def edit; end

  # Create new user account
  def create
    @user = User.new(user_params)

    if @user.save
      if is_administrator?
        # Admin is creating another user – stay logged in as admin
        redirect_to users_path, notice: "User account created successfully."
      else
        # Normal public signup
        session[:user_id] = @user.id
        redirect_to userhome_path, notice: "Welcome to MyQuote!"
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Update user profile
  def update
    if @user.update(user_params)
      redirect_to @user, notice: "Profile updated!"
    else
      # Show form again with validation errors
      render :edit, status: :unprocessable_entity
    end
  end

  # Delete user account (admin only)
  def destroy
    @user.destroy
    redirect_to users_path, notice: "User deleted."
  end

  private

  # Find the specific user we're working with
  def set_user; @user = User.find(params[:id]); end
  
  # Security: users can only manage their own profile unless they're admin
  def authorize_self_or_admin!; redirect_to root_path unless is_administrator? || @user == current_user; end

  # Security: only allow permitted parameters for user data
  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation, :is_admin, :status)
  end
end