require_relative 'application_helper'
module PropertiesHelper
    def check_wishlist(id)
        @wishlist = Wishlist.where("property_id = ? AND student_id = ?", id, @user.student_id).first
        @user=User.find_by(id: session[:user_id])
        if @wishlist&.is_interested == true && @wishlist&.student_id == @user.student_id
            return true
        else
            return false
        end
    end
end
