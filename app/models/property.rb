class Property < ApplicationRecord
  belongs_to :landlord

  def self.filter(min_price, max_price)
    where('price >= ? AND price <= ?', min_price, max_price)
  end 

  has_many :wishlists
  has_many :students, through: :wishlists
end
