class RoomsController < ApplicationController
  def show
    @room = Room.find_by!(token: params[:token])
  end

  def create
    room = Room.create!
    redirect_to room_path(room), notice: t('.notice')
  end
end
