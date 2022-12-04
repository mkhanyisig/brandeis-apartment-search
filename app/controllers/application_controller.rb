class ApplicationController < ActionController::Base

  helper_method :current_user, :logged_in?

  add_flash_types :info, :error, :warning, :notice, :messages, :danger

  def hello
    render html: "Brandeis Apartment Search"
  end
    render html: "Brandeis Apartment Search - Homepage"
    #redirect_to "/homepage"
  end


  def current_user
      @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end

  def logged_in?
      !!current_user
  end

  def require_user
  if !logged_in?
    flash.now[:alert] = "You must be logged in to perform that action."
    redirect_to login_path
    end
  end
