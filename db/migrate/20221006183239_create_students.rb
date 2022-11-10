class CreateStudents < ActiveRecord::Migration[7.0]
  def change
    create_table :students do |t|
      t.string :name
      t.integer :budget
      t.string :email
      t.string :class_standing

      t.timestamps
    end
  end
end
