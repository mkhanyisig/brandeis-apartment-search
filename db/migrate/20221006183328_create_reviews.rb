class CreateReviews < ActiveRecord::Migration[7.0]
  def change
    create_table :reviews do |t|
      t.references :landlord, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true
      t.integer :score
      t.text :review

      t.timestamps
    end
  end
end
