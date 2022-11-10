class ReviewsController < ApplicationController

  def landlord
    @reviews = Review.find(params[:landlord_id])
  end
  
end
