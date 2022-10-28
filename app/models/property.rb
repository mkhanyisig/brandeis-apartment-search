class Property < ApplicationRecord
  belongs_to :landlord

  def self.filter(min_price, max_price)
    where('price >= ? AND price <= ?', min_price, max_price)
  end 

end
