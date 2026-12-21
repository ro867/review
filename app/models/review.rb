class Review < ApplicationRecord
  validates :comment, presence: true
  belongs_to :user
  belongs_to :shop

  validates :comment, presence: true
  validates :evaluation, inclusion: { in: [true, false] }
  validates :shop_id, uniqueness: { scope: :user_id }
end
