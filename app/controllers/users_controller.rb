class UsersController < ApplicationController
    def new
        @user= User.new
    end

    def create
        @user = User.new(user_params)
        if @user.is_student
          student=Student.create(name: @user.username, email: @user.email)
          @user.student_id=student.id
        else
          landlord=Landlord.create(name: @user.username, email: @user.email)
          @user.landlord_id=landlord.id
        end
        if @user.save
          flash[:notice] = "User created."
          reset_session
          session[:user_id] = @user.id

          redirect_to root_path
        else
          flash[:danger] = "Please provide all required 'New User' fields to Sign up"
          redirect_to "/signup"
        end
    end

    private
    def user_params
        params.require(:user).permit(:username, :email, :password, :password_confirmation, :is_student)
    end
end
