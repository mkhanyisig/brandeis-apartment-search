class CreateLandlords < ActiveRecord::Migration[7.0]
  def change
    create_table :landlords do |t|
      t.integer :landlord_id
      t.string :name
      t.integer :property_id
      t.integer :review_overall

      t.timestamps
    end
  end
end
