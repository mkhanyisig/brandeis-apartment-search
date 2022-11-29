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
          format.html { redirect_to "/properties/list", notice: 'Review was successfully created.' }
          format.json { render :list, status: :created, location: @review }
      else
          format.html { render :create }
          format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  def review_params
    params.permit(:score, :review, :student_id, :landlord_id)
  end
end

