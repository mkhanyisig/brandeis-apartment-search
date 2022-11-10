class Student < ApplicationRecord
    has_many :wishlists
    has_many :properties, through: :wishlists    
end
