require "test_helper"

class PropertiesControllerTest < ActionDispatch::IntegrationTest
    test "should get index" do
        get properties_url
        assert_response :success
    end

    test "should get show" do
        get properties_url
        assert_response :success
    end

    test "should get new" do
        get new_property_url
        assert_response :success
    end

end
