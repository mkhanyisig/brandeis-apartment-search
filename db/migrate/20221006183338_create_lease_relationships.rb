class CreateLeaseRelationships < ActiveRecord::Migration[7.0]
  def change
    create_table :lease_relationships do |t|
      t.references :student, null: false, foreign_key: true
      t.references :property, null: false, foreign_key: true
      t.references :landlord, null: false, foreign_key: true
      t.date :lease_start_date
      t.date :lease_end_date
      t.boolean :paid_security_deposit
      t.boolean :paid_last_month_deposit

      t.timestamps
    end
  end
end
