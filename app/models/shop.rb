class Shop < ApplicationRecord
    has_many :reviews

    validates :name, presence: true
    validates :prefecture, presence: true
end
