module ApplicationHelper
    def get_student_by_id(id)
        return Student.find(id)
    end

    def get_landlord_by_id(wishlist)
        return Landlord.find(wishlist.property.landlord_id)
    end

    def check_accessibility_landlord
        @user = User.find_by(id: session[:user_id])
        if @user
            if !@user.is_student
                @landlord = Landlord.find_by(id: @user.landlord_id)
            else
                redirect_to "/login"
                flash[:warning] = "You are not a landlord"
            end
        else
            redirect_to "/login"
            flash[:warning] = "You are not logged in"
        end
    end

    def check_accessibility_student
        @user = User.find_by(id: session[:user_id])
        if @user
            if @user.is_student
                @wishlists = Wishlist.where(student_id: @user.student_id)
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
