class CreateUsers < ActiveRecord::Migration[7.0]
  def change
    create_table :users do |t|
      t.string :username
      t.string :password_digest
      t.string :email
      t.boolean :is_student
      t.references :student,  foreign_key: true
      t.references :landlord,  foreign_key: true

      t.timestamps
    end
  end
end
