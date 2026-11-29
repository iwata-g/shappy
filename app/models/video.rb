class Video < ApplicationRecord
  YOUTUBE_URL_REGEX = %r{
    \Ahttps?://(?:www\.|m\.)?
    (?:youtube\.com/(?:watch\?(?:.*&)?v=|shorts/|embed/|live/)|youtu\.be/)
    ([a-zA-Z0-9_-]{11})(?:[?&].*)?\z
  }x

  belongs_to :room

  enum :category_tag, { hilarious: 0, healing: 1, moving: 2 }

  before_validation :strip_url

  validates :url, presence: true,
                  uniqueness: { scope: :room_id },
                  format: { with: YOUTUBE_URL_REGEX }
  validates :category_tag, presence: true

  def youtube_video_id
    url&.match(YOUTUBE_URL_REGEX)&.[](1)
  end

  def thumbnail_url
    return nil unless youtube_video_id

    host = %w[img youtube com].join('.')
    "https://#{host}/vi/#{youtube_video_id}/hqdefault.jpg"
  end

  private

  def strip_url
    self.url = url.strip if url.present?
  end
end
