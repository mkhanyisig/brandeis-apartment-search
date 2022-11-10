class CreateProperties < ActiveRecord::Migration[7.0]
  def change
    create_table :properties do |t|
      t.boolean :is_graduate_allowed
      t.integer :max_occupancy
      t.string :address
      t.boolean :is_undergrad_allowed
      t.references :landlord, null: false, foreign_key: true
      t.integer :rent_per_month
      t.integer :time_from_campus_walking
      t.integer :time_from_campus_driving
      t.boolean :has_onstreet_parking
      t.boolean :has_garage_parking
      t.integer :number_of_rooms
      t.integer :number_of_bathrooms
      t.boolean :in_unit_laundry
      t.boolean :is_pet_allowed
      t.boolean :is_utilities_included
      t.boolean :is_furnished
      t.text :additional_info

      t.timestamps
    end
  end
end
