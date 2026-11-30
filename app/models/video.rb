class Video < ApplicationRecord
  belongs_to :room

  enum :category_tag, { hilarious: 0, healing: 1, moving: 2 }

  before_validation :strip_url

  validates :url, presence: true,
                  uniqueness: { scope: :room_id },
                  format: { with: YoutubeUrlParser::YOUTUBE_URL_REGEX }
  validates :category_tag, presence: true

  def youtube_video_id
    YoutubeUrlParser.extract_id(url)
  end

  def thumbnail_url
    YoutubeUrlParser.thumbnail_url(url)
  end

  private

  def strip_url
    self.url = url.strip if url.present?
  end
end
