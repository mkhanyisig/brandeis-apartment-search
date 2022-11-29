class HomepageController < ApplicationController
    def index
        @properties = Property.all
        @user = User.find_by(id: session[:user_id])
    end
end
