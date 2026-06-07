class UsersController < ApplicationController
  # Renders the signup form
  def new
    @user = User.new
  end

  # Processes the form submission and saves the user to the database
  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id # Automatically log them in after signup
      redirect_to root_path, notice: "Account created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  # Strong parameters to safely filter user input
  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end