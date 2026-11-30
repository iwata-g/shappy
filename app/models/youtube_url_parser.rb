class YoutubeUrlParser
  YOUTUBE_URL_REGEX = %r{
    \Ahttps?://(?:www\.|m\.)?
    (?:youtube\.com/(?:watch\?(?:.*&)?v=|shorts/|embed/|live/)|youtu\.be/)
    ([a-zA-Z0-9_-]{11})(?:[?&].*)?\z
  }x

  def self.extract_id(url)
    url.to_s.strip.match(YOUTUBE_URL_REGEX)&.[](1)
  end

  def self.valid?(url)
    extract_id(url).present?
  end

  def self.thumbnail_url(url)
    video_id = extract_id(url)
    return nil unless video_id

    host = %w[img youtube com].join('.')
    "https://#{host}/vi/#{video_id}/hqdefault.jpg"
  end
end
