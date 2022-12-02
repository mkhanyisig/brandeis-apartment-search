require "test_helper"

class PropertyTest < ActiveSupport::TestCase
    def setup
        @property = properties(:first_property)
    end

    test "should be valid" do
        assert @property.valid?
    end

    test "address should be present" do
        @property.address = "123 Main St"
        assert @property.valid?
    end

    test "max_occupancy should be present" do
        @property.max_occupancy = 4
        assert @property.valid?
    end

    test "is_undergrad_allowed should be present" do
        @property.is_undergrad_allowed = true
        assert @property.valid?
    end

    test "is_graduate_allowed should be present" do
        @property.is_graduate_allowed = true
        assert @property.valid?
    end

    test "rent_per_month should be present" do
        @property.rent_per_month = 4000
        assert @property.valid?
    end

    test "time_from_campus_walking should be present" do
        @property.time_from_campus_walking = 10
        assert @property.valid?
    end

    test "time_from_campus_driving should be present" do
        @property.time_from_campus_driving = 5
        assert @property.valid?
    end

    test "has_onstreet_parking should be present" do
        @property.has_onstreet_parking = true
        assert  @property.valid?
    end

    test "has_garage_parking should be present" do
        @property.has_garage_parking = true
        assert @property.valid?
    end

    test "number_of_rooms should be present" do
        @property.number_of_rooms = 3
        assert @property.valid?
    end

    test "number_of_bathrooms should be present" do
        @property.number_of_bathrooms = 2
        assert @property.valid?
    end

    test "in_unit_laundry should be present" do
        @property.in_unit_laundry = true
        assert @property.valid?
    end

    test "is_pet_allowed should be present" do
        @property.is_pet_allowed = true
        assert @property.valid?
    end

    test "is_utilities_included should be present" do
        @property.is_utilities_included = true
        assert @property.valid?
    end

    test "is_furnished should be present" do
        @property.is_furnished = true
        assert @property.valid?
    end

    test "additional_info should be present" do
        @property.additional_info = "This is a great apartment"
        assert @property.valid?
    end

    test "is landlord present" do
        @property.landlord = landlords(:john)
        assert @property.valid?
    end





end
