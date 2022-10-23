class Property < ApplicationRecord
  belongs_to :landlord
  has_many :wishlists
  has_many :students, through: :wishlists
end
