class Shop < ApplicationRecord
    has_many :reviews, dependent: :destroy

    validates :name, presence: true
    validates :prefecture, presence: true
end
