# Demo seed data. Every landlord, student, property and review is fictional:
# names are invented, emails use the reserved example.test domain and street
# names are placeholders. Coordinates are stored so nothing is geocoded over
# the network.
#
# Safe to run more than once: records are found by a stable key and only
# created when missing, so existing rows are never overwritten.
#
# Demo logins (fictional accounts, documented in the README):
#   student:  demo_student  / brandeis-demo
#   landlord: demo_landlord / brandeis-demo

demo_password = "brandeis-demo"

landlord_rows = [
  { name: "Maple Demo Rentals",       email: "maple.rentals@example.test" },
  { name: "Harbor Sample Properties", email: "harbor.sample@example.test" },
  { name: "Fictional Housing Co.",    email: "fictional.housing@example.test" },
  { name: "Juniper Demo Homes",       email: "juniper.homes@example.test" },
  { name: "Placeholder Realty",       email: "placeholder.realty@example.test" },
].freeze

student_rows = [
  { name: "Ada Demo",          email: "ada.demo@example.test",          class_standing: "Freshman" },
  { name: "Ben Sample",        email: "ben.sample@example.test",        class_standing: "Sophomore" },
  { name: "Cara Example",      email: "cara.example@example.test",      class_standing: "Junior" },
  { name: "Dev Placeholder",   email: "dev.placeholder@example.test",   class_standing: "Senior" },
  { name: "Eli Fiction",       email: "eli.fiction@example.test",       class_standing: "Graduate" },
  { name: "Fay Testcase",      email: "fay.testcase@example.test",      class_standing: "Junior" },
  { name: "Gus Mockley",       email: "gus.mockley@example.test",       class_standing: "Senior" },
  { name: "Hana Sample",       email: "hana.sample@example.test",       class_standing: "Graduate" },
].freeze

# landlord: index into landlord_rows
property_rows = [
  { landlord: 0, address: "12 Sample Lane, Waltham, MA (fictional)",        lat: 42.3689, lng: -71.2541, rent: 1850, rooms: 2, baths: 1, occupancy: 2, walk: 12, drive: 4,  laundry: true,  pets: false, furnished: false, utilities: true,  garage: false, street: true,  grad: true,  undergrad: true,  info: "Sunny two-bedroom near the commuter rail. Sample listing for the demo." },
  { landlord: 0, address: "48 Sample Lane, Waltham, MA (fictional)",        lat: 42.3701, lng: -71.2523, rent: 2400, rooms: 3, baths: 1, occupancy: 3, walk: 15, drive: 5,  laundry: true,  pets: true,  furnished: false, utilities: false, garage: false, street: true,  grad: true,  undergrad: true,  info: "Three bedrooms with a shared backyard. Sample listing for the demo." },
  { landlord: 1, address: "7 Demo Court, Waltham, MA (fictional)",          lat: 42.3632, lng: -71.2488, rent: 1500, rooms: 1, baths: 1, occupancy: 1, walk: 18, drive: 6,  laundry: false, pets: false, furnished: true,  utilities: true,  garage: false, street: true,  grad: true,  undergrad: false, info: "Furnished studio, utilities included. Sample listing for the demo." },
  { landlord: 1, address: "220 Demo Court, Waltham, MA (fictional)",        lat: 42.3619, lng: -71.2465, rent: 3200, rooms: 4, baths: 2, occupancy: 4, walk: 22, drive: 7,  laundry: true,  pets: true,  furnished: false, utilities: false, garage: true,  street: false, grad: true,  undergrad: true,  info: "Four-bedroom house with a garage. Sample listing for the demo." },
  { landlord: 2, address: "5 Placeholder Avenue, Waltham, MA (fictional)",  lat: 42.3675, lng: -71.2610, rent: 2100, rooms: 2, baths: 2, occupancy: 2, walk: 8,  drive: 3,  laundry: true,  pets: false, furnished: true,  utilities: true,  garage: false, street: true,  grad: false, undergrad: true,  info: "Two bed, two bath, an eight-minute walk to campus. Sample listing for the demo." },
  { landlord: 2, address: "31 Placeholder Avenue, Waltham, MA (fictional)", lat: 42.3662, lng: -71.2633, rent: 2750, rooms: 3, baths: 2, occupancy: 3, walk: 10, drive: 3,  laundry: true,  pets: true,  furnished: false, utilities: false, garage: true,  street: true,  grad: true,  undergrad: true,  info: "Three bedrooms over two floors. Sample listing for the demo." },
  { landlord: 3, address: "9 Fictional Way, Waltham, MA (fictional)",       lat: 42.3741, lng: -71.2398, rent: 1650, rooms: 1, baths: 1, occupancy: 2, walk: 25, drive: 8,  laundry: false, pets: true,  furnished: false, utilities: true,  garage: false, street: true,  grad: true,  undergrad: true,  info: "Quiet one-bedroom near the river path. Sample listing for the demo." },
  { landlord: 3, address: "64 Fictional Way, Waltham, MA (fictional)",      lat: 42.3756, lng: -71.2371, rent: 3600, rooms: 5, baths: 2, occupancy: 5, walk: 28, drive: 9,  laundry: true,  pets: false, furnished: false, utilities: false, garage: true,  street: true,  grad: true,  undergrad: true,  info: "Five-bedroom house suited to a group. Sample listing for the demo." },
  { landlord: 4, address: "3 Example Street, Waltham, MA (fictional)",      lat: 42.3598, lng: -71.2552, rent: 1950, rooms: 2, baths: 1, occupancy: 2, walk: 14, drive: 5,  laundry: false, pets: false, furnished: false, utilities: true,  garage: false, street: true,  grad: true,  undergrad: false, info: "Graduate-only two-bedroom. Sample listing for the demo." },
  { landlord: 4, address: "77 Example Street, Waltham, MA (fictional)",     lat: 42.3584, lng: -71.2579, rent: 2300, rooms: 3, baths: 1, occupancy: 3, walk: 16, drive: 5,  laundry: true,  pets: true,  furnished: true,  utilities: false, garage: false, street: false, grad: true,  undergrad: true,  info: "Furnished three-bedroom, pets welcome. Sample listing for the demo." },
].freeze

# landlord: index into landlord_rows, student: index into student_rows
review_rows = [
  { landlord: 0, student: 0, score: 5, review: "Repairs were handled within a day and the lease was clear. (Sample review.)" },
  { landlord: 0, student: 1, score: 4, review: "Good communication, though the heating took a while to fix. (Sample review.)" },
  { landlord: 1, student: 2, score: 3, review: "Fair rent for the area, slow to return the deposit. (Sample review.)" },
  { landlord: 1, student: 3, score: 4, review: "Responsive by email and flexible on move-in dates. (Sample review.)" },
  { landlord: 2, student: 4, score: 5, review: "Very close to campus and the unit matched the listing. (Sample review.)" },
  { landlord: 2, student: 5, score: 2, review: "Noisy building and maintenance requests were often missed. (Sample review.)" },
  { landlord: 3, student: 6, score: 4, review: "Spacious house for a group; utilities were split fairly. (Sample review.)" },
  { landlord: 3, student: 7, score: 3, review: "Decent place, but the parking situation was confusing. (Sample review.)" },
  { landlord: 4, student: 0, score: 4, review: "Quiet street and a straightforward landlord. (Sample review.)" },
  { landlord: 4, student: 2, score: 5, review: "Furnished and ready on day one. Would rent again. (Sample review.)" },
].freeze

ActiveRecord::Base.transaction do
  landlords = landlord_rows.map do |attrs|
    Landlord.find_or_create_by!(email: attrs[:email]) { |l| l.name = attrs[:name] }
  end

  students = student_rows.map do |attrs|
    Student.find_or_create_by!(email: attrs[:email]) do |s|
      s.name = attrs[:name]
      s.class_standing = attrs[:class_standing]
    end
  end

  property_rows.each do |p|
    Property.find_or_create_by!(address: p[:address]) do |property|
      property.landlord = landlords.fetch(p[:landlord])
      property.latitude = p[:lat]
      property.longitude = p[:lng]
      property.rent_per_month = p[:rent]
      property.number_of_rooms = p[:rooms]
      property.number_of_bathrooms = p[:baths]
      property.max_occupancy = p[:occupancy]
      property.time_from_campus_walking = p[:walk]
      property.time_from_campus_driving = p[:drive]
      property.in_unit_laundry = p[:laundry]
      property.is_pet_allowed = p[:pets]
      property.is_furnished = p[:furnished]
      property.is_utilities_included = p[:utilities]
      property.has_garage_parking = p[:garage]
      property.has_onstreet_parking = p[:street]
      property.is_graduate_allowed = p[:grad]
      property.is_undergrad_allowed = p[:undergrad]
      property.additional_info = p[:info]
    end
  end

  review_rows.each do |r|
    Review.find_or_create_by!(landlord: landlords.fetch(r[:landlord]), student: students.fetch(r[:student])) do |review|
      review.score = r[:score]
      review.review = r[:review]
    end
  end

  # Wishlist interest from the demo student, so the student's WishList and
  # the landlord's Inquiries pages have something to show.
  [0, 4].each do |index|
    property = Property.find_by!(address: property_rows.fetch(index)[:address])
    Wishlist.find_or_create_by!(student: students.first, property: property) { |w| w.is_interested = true }
  end

  User.find_or_create_by!(username: "demo_student") do |user|
    user.email = "demo.student@example.test"
    user.password = demo_password
    user.is_student = true
    user.student = students.first
  end

  User.find_or_create_by!(username: "demo_landlord") do |user|
    user.email = "demo.landlord@example.test"
    user.password = demo_password
    user.is_student = false
    user.landlord = landlords.first
  end

  landlords.each do |landlord|
    average = landlord.reviews.average(:score)
    landlord.update!(review_overall: average.round(1).to_s) if average && landlord.review_overall.blank?
  end
end

puts "Demo seed data: #{Landlord.count} landlords, #{Student.count} students, " \
     "#{Property.count} properties, #{Review.count} reviews, #{User.count} logins."
