class Review < ApplicationRecord
  belongs_to :landlord
  belongs_to :student
end
