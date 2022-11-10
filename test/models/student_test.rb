require "test_helper"

class StudentTest < ActiveSupport::TestCase
  def setup
    @student = students(:student)
  end

  test "should be valid" do
    assert @student.valid?
  end

  test "name should be present" do
    @student.name = "John"
    assert @student.valid?
  end

  test "email should be present" do
    @student.email = "JohnLervandal@brandeis.edu"
    assert @student.valid?
  end 

  test "is class_standing present" do
    @student.class_standing = "Senior"
    assert @student.valid?
  end

end
