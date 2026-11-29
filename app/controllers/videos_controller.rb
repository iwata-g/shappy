class VideosController < ApplicationController
  def create
    @room = Room.find_by!(token: params[:room_token])
    @video = @room.videos.new(video_params)

    existing_video = find_existing_video(@room, @video)
    return render_duplicate_error(existing_video) if existing_video

    @video.save ? render_create_success : render_validation_error
  end

  private

  def video_params
    params.require(:video).permit(:url, :category_tag)
  end

  def find_existing_video(room, new_video)
    video_id = new_video.youtube_video_id
    return room.videos.find_by(url: new_video.url) if video_id.blank?

    room.videos.select(&:persisted?).detect { |v| v.youtube_video_id == video_id }
  end

  def render_create_success
    respond_to do |format|
      format.html { redirect_to room_path(@room), notice: t('.notice') }
      format.json { render json: { redirect_url: room_path(@room) }, status: :created }
    end
  end

  def render_duplicate_error(existing_video)
    message = t('.duplicate')
    respond_to do |format|
      format.json do
        render json: { duplicate: true, existing_video_id: existing_video.id, message: message },
               status: :unprocessable_content
      end
      format.html do
        @video.errors.add(:url, :taken)
        @videos = @room.videos.order(created_at: :desc)
        render 'rooms/show', status: :unprocessable_content
      end
    end
  end

  def render_validation_error
    respond_to do |format|
      format.json do
        render json: { duplicate: false, errors: @video.errors.full_messages },
               status: :unprocessable_content
      end
      format.html do
        @videos = @room.videos.order(created_at: :desc)
        render 'rooms/show', status: :unprocessable_content
      end
    end
  end
end
