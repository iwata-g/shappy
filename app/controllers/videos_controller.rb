class VideosController < ApplicationController
  def create
    @room = Room.find_by!(token: params[:room_token])
    @video = @room.videos.new(video_params)

    if @video.save
      redirect_to room_path(@room), notice: t('.notice')
    else
      @videos = @room.videos.order(created_at: :desc)
      render 'rooms/show', status: :unprocessable_content
    end
  end

  private

  def video_params
    params.require(:video).permit(:url, :category_tag)
  end
end
