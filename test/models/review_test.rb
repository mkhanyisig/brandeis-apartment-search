require "test_helper"

class ReviewTest < ActiveSupport::TestCase

  # def setup
  #   @landlord = landlords(:michael)
  #   @student = students(:one)
  #   @review = @landlord.reviews.build(text: "Lorem ipsum", score: 2, student_id: @student.id)
  # end

  # test "should be valid" do
  #   assert @review.valid?
  # end

  # test "landlord id should be present" do
  #   @review.landlord_id = nil
  #   assert_not @review.valid?
  # end

  # test "student id should be present" do
  #   @review.student_id = nil
  #   assert_not @review.valid?
  # end

  # test "text should be present" do
  #   @review.text = "   "
  #   assert_not @review.valid?
  # end

  # test "text should be at most 140 characters" do
  #   @review.text = "a" * 141
  #   assert_not @review.valid?
  # end

  # test "order should be most recent first" do
  #   assert_equal reviews(:most_recent), Review.first
  # end

end
