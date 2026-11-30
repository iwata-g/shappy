class VideosController < ApplicationController
  def create
    @room = Room.find_by!(token: params[:room_token])
    result = Videos::CreateService.new(room: @room, params: video_params).call
    @video = result.video

    if result.success?
      render_create_success
    elsif result.duplicate?
      render_duplicate_error(result.existing_video)
    else
      render_validation_error
    end
  end

  private

  def video_params
    params.require(:video).permit(:url, :category_tag)
  end

  def render_create_success
    respond_to do |format|
      format.html { redirect_to room_path(@room), notice: t('.notice') }
      format.json { render json: { redirect_url: room_path(@room) }, status: :created }
    end
  end

  def render_duplicate_error(existing_video)
    respond_to do |format|
      format.json { render_duplicate_json(existing_video) }
      format.html { render_duplicate_html }
    end
  end

  def render_duplicate_json(existing_video)
    render json: { duplicate: true, existing_video_id: existing_video.id, message: t('.duplicate') },
           status: :unprocessable_content
  end

  def render_duplicate_html
    @video.errors.add(:url, :taken)
    @videos = @room.videos.order(created_at: :desc)
    render 'rooms/show', status: :unprocessable_content
  end

  def render_validation_error
    respond_to do |format|
      format.json do
        render json: { duplicate: false, errors: @video.errors.full_messages }, status: :unprocessable_content
      end
      format.html do
        @videos = @room.videos.order(created_at: :desc)
        render 'rooms/show', status: :unprocessable_content
      end
    end
  end
end
