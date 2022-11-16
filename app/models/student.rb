class Student < ApplicationRecord
    has_many :wishlists
    has_many :properties, through: :wishlists  
    has_many :reviews, dependent: :destroy  
    has_many :lease_relationships, dependent: :destroy
  
end
