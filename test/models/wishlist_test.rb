require "test_helper"

class WishlistTest < ActiveSupport::TestCase
  def setup
    @wishlist = wishlists(:one)
  end

  test "should be valid" do
    assert @wishlist.valid?
  end

  test "student_id should be unique" do
    duplicate_wishlist = @wishlist.dup
    @wishlist.save
    assert_not duplicate_wishlist.valid?
  end

  test "property_id should be unique" do
    duplicate_wishlist = @wishlist.dup
    @wishlist.save
    assert_not duplicate_wishlist.valid?
  end

  test "student_id should be an integer" do
    @wishlist.student_id = "one"
    assert_not @wishlist.valid?
  end

  test "property_id should be an integer" do
    @wishlist.property_id = "one"
    assert_not @wishlist.valid?
  end

  test "student_id should be greater than 0" do
    @wishlist.student_id = 0
    assert_not @wishlist.valid?
  end

  test "property_id should be greater than 0" do
    @wishlist.property_id = 0
    assert_not @wishlist.valid?
  end


end
