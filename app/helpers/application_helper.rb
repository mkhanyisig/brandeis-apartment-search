module ApplicationHelper
    def get_student_by_id(id)
        return Student.find(id)
    end

    def get_landlord_by_id(wishlist)
        return Landlord.find(wishlist.property.landlord_id)
    end
end
