class Review < ApplicationRecord
  belongs_to :restaurant

  validates :content, :restaurant_id, presence: :true
  validates :rate, presence: :true, numericality: { only_integer: true, less_than: 6, greater_than_or_equal_to: 0 }
end
