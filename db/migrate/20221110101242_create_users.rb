class CreateUsers < ActiveRecord::Migration[7.0]
  def change
    #drop_table(:users, if_exists: true) # uncomemnt only if you want to reset
    create_table :users do |t|
      t.string :username
      t.string :email
      t.string :password_digest
      t.timestamps
    end
  end
end
