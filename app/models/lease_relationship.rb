class LeaseRelationship < ApplicationRecord
  belongs_to :student
  belongs_to :property
  belongs_to :landlord
end
