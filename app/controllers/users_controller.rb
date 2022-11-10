class UsersController < ApplicationController
  def new
        @user= User.new
    end

    def create
        @user = User.new(user_params)
        if @user.save
          flash[:notice] = "User created."
          redirect_to root_path
        else
          flash[:danger] = "Please provide all required 'New User' fields to Sign up"
          redirect_to "/signup"
        end
    end

    private
    def user_params
        params.require(:user).permit(:username, :email,:password)
    end
end
