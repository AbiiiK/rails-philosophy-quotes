class ApplicationController < ActionController::Base
  # Make these methods available in views as well as controllers
  helper_method :current_user, :logged_in?, :is_administrator?

  # Get the currently logged-in user (cached for performance)
  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  # Check if anyone is logged in
  def logged_in?
    current_user.present?
  end

  # Check if current user has administrator privileges
  def is_administrator?
    logged_in? && current_user.is_admin?
  end

  private

  # Redirect to login page if user isn't logged in
  def require_login
    redirect_to login_path, alert: "Please sign in." unless logged_in?
  end

  # Restrict access to administrators only
  def require_admin!
    redirect_to root_path, alert: "Access restricted to administrators." unless is_administrator?
  end

  # Users can only manage their own content (or admins can manage anything)
  def require_owner_or_admin!(owner_id)
    redirect_to root_path, alert: "You can only manage your own content." unless is_administrator? || current_user&.id == owner_id
  end
end