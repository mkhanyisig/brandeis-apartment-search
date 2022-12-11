class Property < ApplicationRecord
  validates :address, presence: true
  belongs_to :landlord
  has_many :wishlists, dependent: :destroy
  has_many :students, through: :wishlists
  has_many :lease_relationships, dependent: :destroy
  has_many_attached :image
  geocoded_by :address
  # update coordinate hooks
  geocoded_by :address
  before_update :geocode
  after_validation :geocode, :if => :address_changed?
end
