class CreateStudents < ActiveRecord::Migration[7.0]
  def change
    create_table :students do |t|
      t.integer :student_id
      t.string :name
      t.integer :budget
      t.string :class_standing

      t.timestamps
    end
  end
end
