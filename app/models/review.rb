class Review < ApplicationRecord
  belongs_to :landlord, dependent: :destroy
  belongs_to :student, dependent: :destroy
  default_scope -> { order(created_at: :desc) }
  validates :landlord_id, presence: true
  validates :student_id, presence: true
  validates :review, presence: true, length: { maximum: 140 }
  validates :score, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 10}

end
