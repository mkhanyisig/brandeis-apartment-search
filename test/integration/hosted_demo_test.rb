require "test_helper"

# The hosted demo as visitors use it: read-only mode on, seeded demo logins.
class HostedDemoTest < ActionDispatch::IntegrationTest
  setup do
    capture_io { NetworkGuard.block { load Rails.root.join("db/seeds.rb") } }
    Rails.configuration.x.read_only_demo = true
    @landlord = Landlord.find_by!(email: "maple.rentals@example.test")
    @property = @landlord.properties.first
    @inquiry = Wishlist.joins(:student).find_by!(students: { email: "ada.demo@example.test" }, property: @property)
  end

  teardown do
    Rails.configuration.x.read_only_demo = false
  end

  def log_in(username)
    post "/login", params: { session: { username: username, password: "brandeis-demo" } }
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  def assert_pages_render(*paths)
    paths.each do |path|
      get path
      assert_response :success, "#{path} should render"
    end
  end

  def assert_refused
    assert_response :see_other
    follow_redirect!
    assert_select ".alert-warning", ReadOnlyDemo::MESSAGE
  end

  # Navigation

  test "the demo student can use the original student screens" do
    log_in "demo_student"
    assert_pages_render "/", "/properties", "/properties/#{@property.id}", "/reviews", "/students/inquiries",
                        "/static_pages/about", "/reviews/new?landlord_id=#{@landlord.id}",
                        "/properties/results?rent_per_month=3000"
    get "/logout"
    assert_redirected_to root_path
  end

  test "the demo landlord can use the original landlord screens" do
    log_in "demo_landlord"
    assert_pages_render "/", "/properties/list", "/landlord/reviews", "/landlords/inquiries", "/properties/new",
                        "/properties/#{@property.id}", "/properties/#{@property.id}/edit", "/static_pages/about"
    get "/logout"
    assert_redirected_to root_path
  end

  test "property pages make no network requests" do
    log_in "demo_student"
    NetworkGuard.block { get "/properties/#{@property.id}" }
    assert_response :success
    assert_empty NetworkGuard.attempts
  end

  # Read-only enforcement

  test "signup is refused" do
    assert_no_difference [-> { User.count }, -> { Student.count }, -> { Landlord.count }] do
      post "/signup", params: { user: { username: "new", email: "new@example.test", password: "x",
                                        password_confirmation: "x", is_student: true } }
    end
    assert_refused
  end

  test "landlord writes are refused" do
    log_in "demo_landlord"
    assert_no_difference -> { Property.count } do
      post "/properties", params: { address: "1 New St", rent_per_month: 1 }
      assert_refused
      delete "/properties/#{@property.id}"
      assert_refused
    end
    patch "/properties/#{@property.id}", params: { property: { rent_per_month: 1 } }
    assert_refused
    delete "/properties/1/delete_file"
    assert_refused
    post "/landlords/delete_inquiry", params: { wishlist_id: @inquiry.id }
    assert_refused
    assert_not_equal 1, @property.reload.rent_per_month
    assert @inquiry.reload.is_interested
  end

  test "student writes are refused and send no email" do
    log_in "demo_student"
    assert_no_difference [-> { Review.count }, -> { Wishlist.count }] do
      post "/reviews", params: { score: 5, review: "x", landlord_id: @landlord.id }
      assert_refused
      post "/properties/add_to_wishlist", params: { property_id: @property.id }
      assert_refused
    end
    post "/student_delete_inquiry", params: { wishlist_id: @inquiry.id }
    assert_refused
    assert @inquiry.reload.is_interested
    assert_empty ActionMailer::Base.deliveries
  end

  test "uploads outside the app's controllers are refused" do
    assert_no_difference -> { ActiveStorage::Blob.count } do
      post "/rails/active_storage/direct_uploads",
           params: { blob: { filename: "a.jpg", byte_size: 1, checksum: "x", content_type: "image/jpeg" } }
    end
    assert_response :see_other
  end

  test "GET requests routed to a write action are refused" do
    log_in "demo_landlord"
    # The 2022 routes map GET /properties/update to properties#update, although
    # `resources :properties` matches it as a show page first.
    begin
      get "/properties/update", params: { property: { rent_per_month: 1 } }
    rescue ActiveRecord::RecordNotFound
      # routed to show with id "update": no write
    end
    assert_not_equal 1, @property.reload.rent_per_month
  end

  test "refused requests only redirect back within the site" do
    post "/signup", headers: { "Referer" => "https://evil.example/" }
    assert_redirected_to "/"
    post "/signup", headers: { "Referer" => "http://www.example.com/signup" }
    assert_redirected_to "/signup"
  end
end
