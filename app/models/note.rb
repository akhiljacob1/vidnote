class Note < ApplicationRecord
  belongs_to :video

  # Validations
  validates :content, presence: true, length: { maximum: 5000 }
  validates :timestamp, presence: true, 
            numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
