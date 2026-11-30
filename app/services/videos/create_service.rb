module Videos
  class CreateService
    Result = Data.define(:success?, :duplicate?, :video, :existing_video)

    def initialize(room:, params:)
      @room = room
      @params = params
    end

    def call
      video = @room.videos.new(@params)
      existing = find_existing_video(video)
      return Result.new(success?: false, duplicate?: true, video: video, existing_video: existing) if existing

      saved = video.save
      Result.new(success?: saved, duplicate?: false, video: video, existing_video: nil)
    end

    private

    def find_existing_video(new_video)
      video_id = new_video.youtube_video_id
      return @room.videos.find_by(url: new_video.url) if video_id.blank?

      @room.videos.select(&:persisted?).detect { |v| v.youtube_video_id == video_id }
    end
  end
end
