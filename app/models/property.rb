class Property < ApplicationRecord
  validates :address, presence: true
  belongs_to :landlord
  has_many :wishlists, dependent: :destroy
  has_many :students, through: :wishlists
  has_many :lease_relationships, dependent: :destroy
  has_many_attached :image
  # The demo stores coordinates with each property instead of geocoding the
  # address over the network on save.
  geocoded_by :address

  BRANDEIS_CAMPUS = [42.3657, -71.2597].freeze

  def coordinates?
    latitude.present? && longitude.present?
  end

  # Straight-line distance to campus in miles, or nil without coordinates.
  def miles_to_campus
    return unless coordinates?

    Geocoder::Calculations.distance_between(BRANDEIS_CAMPUS, [latitude, longitude]).round(3)
  end
end
