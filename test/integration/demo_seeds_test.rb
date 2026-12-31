require "test_helper"

class DemoSeedsTest < ActiveSupport::TestCase
  def load_seeds
    capture_io { NetworkGuard.block { load Rails.root.join("db/seeds.rb") } }
    assert_empty NetworkGuard.attempts, "seeds should not make network requests"
  end

  test "seeds run offline and create fictional demo data with coordinates" do
    assert_difference -> { Landlord.count } => 5, -> { Student.count } => 8, -> { Property.count } => 10,
                      -> { Review.count } => 10, -> { Wishlist.count } => 2, -> { User.count } => 2 do
      load_seeds
    end

    seeded = Property.where("address LIKE ?", "%(fictional)")
    assert_equal 10, seeded.count
    assert seeded.all? { |p| p.latitude.present? && p.longitude.present? }
    assert User.find_by(username: "demo_student").authenticate("brandeis-demo")
    assert User.find_by(username: "demo_landlord").authenticate("brandeis-demo")
  end

  test "seeds can run again without duplicating or overwriting records" do
    load_seeds
    landlord = Landlord.find_by!(email: "maple.rentals@example.test")
    landlord.update!(name: "Renamed")

    assert_no_difference [-> { Landlord.count }, -> { Property.count }, -> { Review.count }, -> { User.count }] do
      load_seeds
    end
    assert_equal "Renamed", landlord.reload.name
  end

  test "the network guard catches outbound requests" do
    assert_raises(NetworkGuard::Blocked) do
      NetworkGuard.block { Net::HTTP.get(URI("http://example.test/")) }
    end
    assert_equal ["example.test"], NetworkGuard.attempts
  end
end
