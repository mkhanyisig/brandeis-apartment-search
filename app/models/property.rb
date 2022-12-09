class Property < ApplicationRecord
  belongs_to :landlord
  has_many :wishlists, dependent: :destroy
  has_many :students, through: :wishlists
  has_many :lease_relationships, dependent: :destroy
  has_many_attached :image

end
