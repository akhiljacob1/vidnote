class Video < ApplicationRecord
  has_many :notes, dependent: :destroy
end
