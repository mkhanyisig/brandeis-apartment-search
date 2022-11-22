class Landlord < ApplicationRecord
  has_many :reviews
  has_many :properties, dependent: :destroy
  has_many :lease_relationships, dependent: :destroy
end
