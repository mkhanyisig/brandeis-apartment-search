require "test_helper"

class LandlordTest < ActiveSupport::TestCase
    def setup
        @landlord = landlords(:john)
    end

    test "should be valid" do
        assert @landlord.valid?
    end

    test "name should be present" do
        @landlord.name = "John"
        assert @landlord.valid?
    end

    test "email should be present" do
        @landlord.email = "JohnLervandal@brandeis.edu"
        assert @landlord.valid?
    end 
end
