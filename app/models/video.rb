class Video < ApplicationRecord
  belongs_to :room

  enum :category_tag, { hilarious: 0, healing: 1, moving: 2 }

  validates :url, presence: true, uniqueness: { scope: :room_id }
  validates :category_tag, presence: true
end
