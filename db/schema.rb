# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.0].define(version: 2022_11_12_023804) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "landlords", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.string "review_overall"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lease_relationships", force: :cascade do |t|
    t.bigint "student_id", null: false
    t.bigint "property_id", null: false
    t.bigint "landlord_id", null: false
    t.date "lease_start_date"
    t.date "lease_end_date"
    t.boolean "paid_security_deposit"
    t.boolean "paid_last_month_deposit"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["landlord_id"], name: "index_lease_relationships_on_landlord_id"
    t.index ["property_id"], name: "index_lease_relationships_on_property_id"
    t.index ["student_id"], name: "index_lease_relationships_on_student_id"
  end

  create_table "properties", force: :cascade do |t|
    t.boolean "is_graduate_allowed"
    t.string "address"
    t.boolean "is_undergrad_allowed"
    t.bigint "landlord_id", null: false
    t.integer "rent_per_month"
    t.integer "time_from_campus_walking"
    t.integer "time_from_campus_driving"
    t.boolean "has_onstreet_parking"
    t.boolean "has_garage_parking"
    t.integer "number_of_rooms"
    t.integer "number_of_bathrooms"
    t.boolean "in_unit_laundry"
    t.boolean "is_pet_allowed"
    t.boolean "is_utilities_included"
    t.boolean "is_furnished"
    t.text "additional_info"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["landlord_id"], name: "index_properties_on_landlord_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.bigint "landlord_id", null: false
    t.bigint "student_id", null: false
    t.integer "score"
    t.text "review"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["landlord_id"], name: "index_reviews_on_landlord_id"
    t.index ["student_id"], name: "index_reviews_on_student_id"
  end

  create_table "students", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.string "class_standing"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "username"
    t.string "email"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "is_student"
    t.bigint "student_id", null: false
    t.bigint "landlord_id", null: false
    t.index ["landlord_id"], name: "index_users_on_landlord_id"
    t.index ["student_id"], name: "index_users_on_student_id"
  end

  create_table "welcomes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wishlists", force: :cascade do |t|
    t.bigint "property_id", null: false
    t.bigint "student_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "is_interested"
    t.index ["property_id"], name: "index_wishlists_on_property_id"
    t.index ["student_id"], name: "index_wishlists_on_student_id"
  end

  add_foreign_key "lease_relationships", "landlords"
  add_foreign_key "lease_relationships", "properties"
  add_foreign_key "lease_relationships", "students"
  add_foreign_key "properties", "landlords"
  add_foreign_key "reviews", "landlords"
  add_foreign_key "reviews", "students"
  add_foreign_key "users", "landlords"
  add_foreign_key "users", "students"
  add_foreign_key "wishlists", "properties"
  add_foreign_key "wishlists", "students"
end
