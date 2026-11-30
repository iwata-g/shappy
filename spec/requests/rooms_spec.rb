require 'rails_helper'

RSpec.describe 'Rooms', type: :request do
  describe 'POST /rooms' do
    it '秘密の部屋を新規作成して詳細画面へリダイレクトすること' do
      expect { post rooms_path }.to change(Room, :count).by(1)
      expect(response).to redirect_to(room_path(Room.last))
    end
  end

  describe 'GET /rooms/:token' do
    it 'ストック済み動画を含めて正常に表示されること' do
      room = create(:room)
      create_list(:video, 3, room: room, category_tag: :healing)
      get room_path(room)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include('🌿 癒やし')
    end
  end
end
