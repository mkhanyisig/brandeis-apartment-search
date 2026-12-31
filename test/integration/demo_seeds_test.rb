require "test_helper"

class DemoSeedsTest < ActiveSupport::TestCase
  SEEDS = Rails.root.join("db/seeds.rb")

  def load_seeds
    capture_io { NetworkGuard.block { load SEEDS } }
    assert_empty NetworkGuard.attempts, "seeds should not make network requests"
  end

  def seeded_landlords = Landlord.where("email LIKE ?", "%@example.test")
  def seeded_properties = Property.where("address LIKE ?", "%(fictional)")

  test "seeds run offline and create the fictional demo data" do
    assert_difference -> { Landlord.count } => 5, -> { Student.count } => 8,
                      -> { Property.count } => 10, -> { Review.count } => 10 do
      load_seeds
    end
  end

  test "seeded records are clearly fictional and have stored coordinates" do
    load_seeds

    assert_equal 5, seeded_landlords.count
    assert_equal 8, Student.where("email LIKE ?", "%@example.test").count
    assert_equal 10, seeded_properties.count
    seeded_properties.each do |property|
      assert property.coordinates?, "#{property.address} should have coordinates"
      assert_in_delta 42.366, property.latitude, 0.05
      assert_in_delta(-71.25, property.longitude, 0.05)
    end
    assert seeded_landlords.all? { |l| l.review_overall.present? }
  end

  test "seeds can run again without duplicating records" do
    load_seeds
    assert_no_difference [-> { Landlord.count }, -> { Student.count }, -> { Property.count }, -> { Review.count }] do
      load_seeds
    end
  end

  test "seeds don't overwrite existing records" do
    load_seeds
    landlord = seeded_landlords.first
    landlord.update!(name: "Renamed by a visitor")

    load_seeds
    assert_equal "Renamed by a visitor", landlord.reload.name
  end

  test "the network guard catches outbound requests" do
    assert_raises(NetworkGuard::Blocked) do
      NetworkGuard.block { Net::HTTP.get(URI("http://example.test/")) }
    end
    assert_equal ["example.test"], NetworkGuard.attempts
  end
end
