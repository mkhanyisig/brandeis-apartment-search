class UsersController < ApplicationController
  def new
        @user= User.new
    end

    def create
        @user = User.new(user_params)
        if @user.save
          flash[:info] = "User account created. Welcome "+@user.username+" ! "
          redirect_to "/homepage"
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
