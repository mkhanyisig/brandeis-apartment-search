class StudentsController < ApplicationController
    before_action :check_accessibility, only: [:inquiries, :delete_inquiry, :filter]
    def inquiries
        check_accessibility

        @wishlists = @wishlists.where(is_interested: true)

        render 'students/inquiries'
    end

    def delete_inquiry
        @wishlist = Wishlist.find(params[:wishlist_id])
        @wishlist.update(is_interested: false)
        redirect_to students_url
        flash[:success] = "You have deleted the inquiry"
    end

    def filter
        @wishlists = @wishlists.where(is_interested: true)
        @wishlists = @wishlists.property.where("rent_per_month < ? AND number_of_rooms < ? AND number_of_bathrooms < ?", params[:Max_Price], params[:Rooms], params[:Bathrooms])
        render 'students/inquiries'
    end

    def check_accessibility
        @user = User.find_by(id: session[:user_id])
        if @user
            if @user.is_student
                @wishlists = Wishlist.where(student_id: @user.id)
            else
                redirect_to "/login"
                flash[:warning] = "You are not a student"
            end
        else
            redirect_to "/login" 
            flash[:warning] = "You are not logged in"
        end
    end
end
