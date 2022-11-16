class LeaseRelationship < ApplicationRecord
  belongs_to :student, dependent: :destroy
  belongs_to :property, dependent: :destroy
  belongs_to :landlord, dependent: :destroy
end
