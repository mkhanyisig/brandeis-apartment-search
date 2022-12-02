require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "should be valid" do
    user = User.new(username: "Example User", email: "user@example.com", password: "foobar", password_confirmation: "foobar")
    assert user.valid?
  end 
end
