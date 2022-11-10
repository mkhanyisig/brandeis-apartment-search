require "application_system_test_case"

class PropertiesTest < ApplicationSystemTestCase
  test "visiting the index" do
    visit properties_url
  
    assert_selector "h1", text: "Properties"
  end

  test "filter" do
    visit filter_properties_url

    assert_selector "h1", text: "Filter"
  end

  test "results" do
    visit results_properties_url

    assert_selector "h1", text: "Results"
  end
end
