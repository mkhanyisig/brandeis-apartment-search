class StudentsController < ApplicationController
    include ApplicationHelper
    before_action :check_accessibility_student, only: [:inquiries, :delete_inquiry, :filter, :profile]
    def inquiries
        @wishlists = @wishlists.where(is_interested: true)
        render 'students/inquiries'
    end

    def delete_inquiry
        @wishlist = Wishlist.find(params[:wishlist_id])
        @wishlist.update(is_interested: false)
        redirect_to '/students/inquiries'
        flash.now[:success] = "You have deleted the inquiry"
    end

    def filter
        @wishlists = @wishlists.where(is_interested: true)
        @wishlists = @wishlists.property.where("rent_per_month < ? AND number_of_rooms < ? AND number_of_bathrooms < ?", params[:Max_Price], params[:Rooms], params[:Bathrooms])
        render 'students/inquiries'
    end



    def profile
        render 'students/profile'
    end

end
