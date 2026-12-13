class SessionsController < ApplicationController
  # Display login form
  def new; end

  # Process login attempt
  def create
    # Find user by email
    user = User.find_by(email: params[:email])
    
    # Check credentials and account status
    if user && user.authenticate(params[:password]) && user.status == "Active"
      # Login successful - store user info in session
      session[:user_id] = user.id
      session[:first_name] = user.first_name
      session[:is_admin] = user.is_admin
      
      # Redirect to appropriate dashboard based on role
      redirect_to(user.is_admin ? admin_path : userhome_path, notice: "Logged in successfully!")
    else
      # Login failed - show appropriate error message
      flash.now[:error] = user && user.status != "Active" ? "Account is #{user.status}." : "Invalid credentials."
      render :new, status: :unprocessable_entity
    end
  end

  # Log out user by clearing session
  def destroy
    reset_session
    redirect_to root_path, notice: "Logged out successfully!"
  end
end