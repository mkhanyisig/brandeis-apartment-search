require "test_helper"

class LeaseRelationshipTest < ActiveSupport::TestCase
  def setup
    @lease_relationship = lease_relationships(:lease)
  end

  test "should be valid" do
    assert @lease_relationship.valid?
  end

  test "student should be present" do
    @lease_relationship.student = nil
    assert_not @lease_relationship.valid?
  end

  test "property should be present" do
    @lease_relationship.property = nil
    assert_not @lease_relationship.valid?
  end

end 


