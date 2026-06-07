class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  
  # Makes these methods available inside our HTML views as well as controllers [cite: 3]
  helper_method :current_user, :logged_in?

  def current_user
    # Finds the user if a session exists, caching it in an instance variable [cite: 34, 223]
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    # Returns true if a current_user exists, false otherwise [cite: 223]
    current_user.present?
  end

  def require_user
    # A filter we can use later to block unauthenticated users from certain pages [cite: 226]
    unless logged_in?
      redirect_to login_path, alert: "You must be logged in to do that."
    end
  end
end