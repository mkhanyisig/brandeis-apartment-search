class SessionsController < ApplicationController
  def create
    user = User.find_by(username: params[:session][:username].downcase)
    if user && user.authenticate(params[:session][:password])
      reset_session
      session[:user_id] = user.id
      flash.now[:success] = "Logged in successfully.   Welcome "+user.username+" !!"
      if user.is_student
        redirect_to '/properties'
      else
        redirect_to '/properties/list'
      end
      else
        flash.now[:danger] = "Invalid username/password combination"
        redirect_to '/login'
    end 
  end


  def destroy
    session[:user_id] = nil
    redirect_to root_path # homepage once merged to dev
    flash.now[:info] = "You have been logged out."
  end

  def new
    @user = User.find_by(id: session[:user_id])
  end


end