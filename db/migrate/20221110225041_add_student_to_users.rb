class AddStudentToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :student, :boolean
    add_column :users, :landlord, :boolean
  end
end
