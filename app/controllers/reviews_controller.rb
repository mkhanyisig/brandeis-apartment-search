class ReviewsController < ApplicationController

  def new
    @user = User.find_by(id: session[:user_id])
    @landlord_id = params[:landlord_id]
    puts @user.inspect
  end

  def create
    @user = User.find_by(id: session[:user_id])
    @review = Review.new(review_params)
    respond_to do |format|
      if @review.save
          format.html { redirect_to "/reviews", notice: 'Review was successfully created.' }
          format.json { render :list, status: :created, location: @review }
      else
          format.html { render :create }
          format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  def index
    @user = User.find_by(id: session[:user_id])
    if @user&.is_student
      @student = Student.find(@user.student_id)
      @reviews = @student.reviews.paginate(page: params[:page])
    else
      @reviews = Review.includes(:landlord).paginate(page: params[:page])
    end
  end

  def review_params
    params.permit(:score, :review, :student_id, :landlord_id)
  end
end

