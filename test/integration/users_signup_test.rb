require "test_helper"

class UsersSignupTest < ActionDispatch::IntegrationTest

  # test "invalid signup information" do
  #   get "/signup"
  #   assert_no_difference 'User.count' do
  #     post "/signup", params: { user: { name:  "",
  #                                        email: "user@invalid",
  #                                        password:              "foo",
  #                                        password_confirmation: "bar",
  #                                        is_student: true  } }
  #   end
  #   assert_response :unprocessable_entity
  #   assert_template 'users/new'
  # end
end
