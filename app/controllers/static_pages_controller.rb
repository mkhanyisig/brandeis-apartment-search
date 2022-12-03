class StaticPagesController < ApplicationController
  def about
    @user = User.find_by(id: session[:user_id])
  end
end
