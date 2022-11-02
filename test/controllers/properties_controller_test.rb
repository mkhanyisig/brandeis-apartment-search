require "test_helper"

class PropertiesControllerTest < ActionDispatch::IntegrationTest
    test "should get index" do
        get properties_url
        assert_response :success
    end

    test "should get filter" do 
        get filter_properties_url
        assert_response :success
    end

    test "should get results" do
        get results_properties_url
        assert_response :success
    end
    


 
end
