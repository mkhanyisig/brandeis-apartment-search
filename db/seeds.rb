# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)

require "faker"

class_standing = ["Freshman", "Sophomore", "Junior", "Senior", "Graduate"]
for a in 1..200 do
    cur =  rand(0..4)
    Student.create!(name: Faker::Name.name,
    email: Faker::Internet.email,
    class_standing: class_standing[cur])


    Landlord.create!(name: Faker::Name.name,
        review_overall: Faker::Number.within(range: 1..5),
        email: Faker::Internet.email)

    Property.create!(is_graduate_allowed: Faker::Boolean.boolean,
        is_undergrad_allowed: Faker::Boolean.boolean,
        max_occupancy: Faker::Number.within(range: 1..6),
        address: Faker::Address.full_address,
        landlord_id: Landlord.all.sample.id,
        rent_per_month: Faker::Number.within(range: 1000..5000),
        time_from_campus_walking: Faker::Number.within(range: 1..30),
        time_from_campus_driving: Faker::Number.within(range: 1..15),
        has_onstreet_parking: Faker::Boolean.boolean,
        has_garage_parking: Faker::Boolean.boolean,
        number_of_rooms: Faker::Number.within(range: 1..6),
        number_of_bathrooms: Faker::Number.within(range: 1..5),
        in_unit_laundry: Faker::Boolean.boolean,
        is_pet_allowed: Faker::Boolean.boolean,
        is_utilities_included: Faker::Boolean.boolean,
        is_furnished: Faker::Boolean.boolean,
        additional_info: Faker::Lorem.paragraph,
        latitude: Geocoder.search(:address).first.coordinates[0],
        longitude: Geocoder.search(:address).first.coordinates[1])

    LeaseRelationship.create!(student_id: Student.all.sample.id,
        property_id: Property.all.sample.id,
        landlord_id: Landlord.all.sample.id,
        lease_start_date: Faker::Date.between(from: '2014-09-23', to: '2014-09-25'),
        lease_end_date: Faker::Date.between(from: '2014-09-23', to: '2014-09-25'),
        paid_security_deposit: Faker::Boolean.boolean,
        paid_last_month_deposit: Faker::Boolean.boolean
        )

    Review.create!(landlord_id: Landlord.all.sample.id,
        student_id: Student.all.sample.id,
        score: Faker::Number.within(range: 1..5),
        review: Faker::Lorem.paragraph)

    #Wishlist.create!(student_id: Student.all.sample.id,property_id: Property.all.sample.id, is_interested:Faker::Boolean.boolean(true_ratio: 0.9))
end
