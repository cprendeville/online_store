class SessionsController < ApplicationController
  # Renders the login form
  def new
  end

  # Verifies credentials and builds the user session
  def create
    user = User.find_by(email: params[:email])
    
    # .authenticate is a magic method provided entirely by has_secure_password
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id # Save user ID into encrypted cookie session
      redirect_to root_path, notice: "Logged in successfully!"
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_entity
    end
  end

  # Destroys the user session (Logout)
  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Logged out successfully!"
  end
end