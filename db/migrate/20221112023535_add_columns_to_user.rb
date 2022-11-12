class AddColumnsToUser < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :is_student, :boolean
    add_reference :users, :student, null: false, foreign_key: true
    add_reference :users, :landlord, null: false, foreign_key: true
  end
end
