class Wishlist < ApplicationRecord
  belongs_to :property
  belongs_to :student
end
