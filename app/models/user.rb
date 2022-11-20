class User < ApplicationRecord
  belongs_to :student, optional: true
  belongs_to :landlord, optional: true
  has_secure_password
end
