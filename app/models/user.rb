class User < ApplicationRecord
  belongs_to :student, optional: true
  belongs_to :landlord, optional: true
  validates :username,  presence: true, length: { minimum:2,maximum: 50 }
  validates :email, presence: true, length: { maximum: 255 }
  validates :password, presence: true, length: { maximum: 50 }
  has_secure_password
end
