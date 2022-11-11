class StudentsController < ApplicationController
    def inquiries
        @wishlists = Wishlist.where(student_id: params[:student_id])
        @wishlists.each do |wishlist|
            @wishlists = @wishlists.where(is_interested: true)
        end
        render 'students/inquiries'
    end

    def delete_inquiry
        @wishlist = Wishlist.find(params[:wishlist_id])
        @wishlist.update(is_interested: false)
        redirect_to students_url, :notice => "Successfully deleted inquiry."
    end
end
