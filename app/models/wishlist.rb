class Wishlist < ApplicationRecord
  belongs_to :property
  belongs_to :student
  validates :property_id, uniqueness: { scope: :student_id , message: "You have already added this property to your wishlist" }
end