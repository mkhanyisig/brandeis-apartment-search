module ApplicationHelper
    def get_student_by_id(id)
        return Student.find(id)
    end
end
