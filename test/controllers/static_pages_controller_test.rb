require "test_helper"

class StaticPagesControllerTest < ActionDispatch::IntegrationTest
  test "should get listings-student" do
    get static_pages_listings-student_url
    assert_response :success
  end

  test "should get property-overview" do
    get static_pages_property-overview_url
    assert_response :success
  end
end
