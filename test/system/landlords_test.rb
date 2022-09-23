require "application_system_test_case"

class LandlordsTest < ApplicationSystemTestCase
  setup do
    @landlord = landlords(:one)
  end

  test "visiting the index" do
    visit landlords_url
    assert_selector "h1", text: "Landlords"
  end

  test "should create landlord" do
    visit landlords_url
    click_on "New landlord"

    fill_in "Landlord", with: @landlord.landlord_id
    fill_in "Name", with: @landlord.name
    fill_in "Property", with: @landlord.property_id
    fill_in "Review overall", with: @landlord.review_overall
    click_on "Create Landlord"

    assert_text "Landlord was successfully created"
    click_on "Back"
  end

  test "should update Landlord" do
    visit landlord_url(@landlord)
    click_on "Edit this landlord", match: :first

    fill_in "Landlord", with: @landlord.landlord_id
    fill_in "Name", with: @landlord.name
    fill_in "Property", with: @landlord.property_id
    fill_in "Review overall", with: @landlord.review_overall
    click_on "Update Landlord"

    assert_text "Landlord was successfully updated"
    click_on "Back"
  end

  test "should destroy Landlord" do
    visit landlord_url(@landlord)
    click_on "Destroy this landlord", match: :first

    assert_text "Landlord was successfully destroyed"
  end
end
