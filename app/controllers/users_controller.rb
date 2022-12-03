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
      reset_session
      session[:user_id] = @user.id
      UserMailer.welcome_email(@user).deliver_now

      flash.now[:info] = "User account created. Welcome "+@user.username+" ! "
      if @user.is_student
        redirect_to '/properties'
        
      else  
        redirect_to '/properties/list'
      end
      
    else
      flash.now[:danger] = "Please provide all required 'New User' fields to Signup"
      redirect_to "/signup"
    end
  end 

    private
    def user_params
        params.require(:user).permit(:username, :email, :password, :password_confirmation, :is_student)
    end
  end 