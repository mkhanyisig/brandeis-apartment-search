class SessionsController < ApplicationController
  def create
    user = User.find_by(username: params[:session][:username].downcase)
    if user && user.authenticate(params[:session][:password])
      reset_session
      session[:user_id] = user.id # log in
      redirect_to '/properties'
      flash[:success] = "Logged in successfully.   Welcome "+user.username+" !!"
    else
      redirect_to "/login"
      flash[:warning] = "Invalid Username or Password. Please try again"
    end
  end


  def destroy
    session[:user_id] = nil
    redirect_to root_path # homepage once merged to dev
    flash[:info] = "You have been logged out."
  end

  def new
    @user = User.find_by(id: session[:user_id])
  end


end
