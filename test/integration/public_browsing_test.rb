require "test_helper"

class PublicBrowsingTest < ActionDispatch::IntegrationTest
  # Note: `properties_path` points at /properties/new in this app, because the
  # collection route `post "new"` claims that name first. Use the literal path.
  setup do
    @landlord = landlords(:john)
    @property = properties(:first_property)
    @mapped = Property.create!(landlord: @landlord, address: "1 Mapped Lane, Waltham, MA (fictional)",
                               rent_per_month: 1800, latitude: 42.3689, longitude: -71.2541)
  end

  # Anonymous visitors

  test "homepage renders for visitors with the demo banner" do
    get root_path
    assert_response :success
    assert_select ".demo-banner", text: /Demo — sample data only/
  end

  test "demo banner appears on other pages too" do
    get "/properties"
    assert_select ".demo-banner", 1
  end

  test "property listings render for visitors without landlord controls" do
    get "/properties"
    assert_response :success
    assert_select "h1", /Available Properties/
    assert_match @property.address, response.body
    assert_select "form.button_to[action=?]", property_path(@property), count: 0
    assert_select "button.star-button", count: 0
  end

  test "property listings use a local placeholder instead of a real listing photo" do
    get "/properties"
    assert_no_match "apartments.com", response.body
    assert_select "img[alt=?]", "Sample listing (no photo)"
  end

  test "property details render for visitors when coordinates are missing" do
    assert_nil @property.latitude
    get property_path(@property)
    assert_response :success
    assert_match @property.address, response.body
    assert_select "iframe", count: 0
    assert_select "a", text: "Add review", count: 0
  end

  test "property details use stored coordinates" do
    get property_path(@mapped)
    assert_response :success
    assert_select "#property-info[data-latitude=?][data-longitude=?]", "42.3689", "-71.2541"
    assert_match "#{@mapped.miles_to_campus}", response.body
    assert_select "iframe[src*=?]", "42.3689,-71.2541"
  end

  test "property details link to the landlord's reviews" do
    get property_path(@property)
    assert_select "a[href=?]", reviews_of_landlord_path(id: @landlord.id)
  end

  test "reviews index shows all reviews to visitors" do
    get reviews_path
    assert_response :success
    assert_select "h1", /All Reviews/
    assert_select ".review-card", Review.count
  end

  test "landlord reviews show all reviews to visitors" do
    get reviews_of_landlord_path
    assert_response :success
    assert_select "h1", /All Reviews/
  end

  test "landlord reviews can be filtered to one landlord and sorted" do
    get reviews_of_landlord_path(id: @landlord.id, sort_by: "scoreHL")
    assert_response :success
    assert_select "h1", "Reviews of #{@landlord.name}"
    assert_select ".review-card", @landlord.reviews.count
  end

  test "landlord-only property list redirects visitors to login" do
    get list_properties_path
    assert_redirected_to "/login"
  end

  # Logged-in users

  test "students see their own reviews and cannot open the landlord list" do
    student = students(:student)
    user = User.create!(username: "demo-student", email: "demo-student@example.test", password: "password",
                        is_student: true, student: student)
    log_in_as(user)

    get reviews_path
    assert_response :success
    assert_select "h1", /My Reviews/
    assert_select ".review-card", student.reviews.count

    get list_properties_path
    assert_redirected_to "/login"

    get reviews_of_landlord_path
    assert_response :success
  end

  test "landlords see their own properties and reviews" do
    user = User.create!(username: "demo-landlord", email: "demo-landlord@example.test", password: "password",
                        is_student: false, landlord: @landlord)
    log_in_as(user)

    get list_properties_path
    assert_response :success
    assert_match @mapped.address, response.body

    get reviews_of_landlord_path
    assert_response :success
    assert_select "h1", "Reviews of #{@landlord.name}"

    get reviews_path
    assert_response :success
    assert_select "h1", /All Reviews/
  end

  test "a session for a deleted user falls back to visitor pages" do
    user = User.create!(username: "gone", email: "gone@example.test", password: "password", is_student: true,
                        student: students(:student))
    log_in_as(user)
    user.destroy

    get "/static_pages/about"
    assert_response :success
    assert_select "a[href=?]", "/login"
  end

  # Geocoding

  test "saving a property makes no network request" do
    NetworkGuard.block do
      Property.create!(landlord: @landlord, address: "2 Offline Road, Waltham, MA (fictional)")
      @mapped.update!(address: "3 Offline Road, Waltham, MA (fictional)")
    end
    assert_empty NetworkGuard.attempts
  end

  test "property pages render without network access" do
    NetworkGuard.block do
      get property_path(@property)
      get property_path(@mapped)
      get "/properties"
    end
    assert_response :success
    assert_empty NetworkGuard.attempts
  end
end
