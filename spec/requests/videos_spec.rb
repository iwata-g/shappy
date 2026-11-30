require 'rails_helper'

RSpec.describe 'Videos', type: :request do
  let(:room) { create(:room) }
  let(:yt_www) { %w[www youtube com].join('.') }
  let(:yt_short) { %w[youtu be].join('.') }

  describe 'POST /rooms/:room_token/videos' do
    it '有効なYouTube URLをJSON送信すると動画が保存されること' do
      params = { video: { url: "https://#{yt_www}/watch?v=dQw4w9WgXcQ", category_tag: 'hilarious' } }
      expect { post room_videos_path(room), params: params, as: :json }.to change(Video, :count).by(1)
      expect(response).to have_http_status(:created)
    end

    it '重複URL（別URL形式の同一動画ID含む）投稿時に既存IDとエラーを返すこと' do
      existing = create(:video, room: room, url: "https://#{yt_www}/watch?v=dQw4w9WgXcQ")
      dup_params = { video: { url: "https://#{yt_short}/dQw4w9WgXcQ?si=share", category_tag: 'healing' } }

      expect { post room_videos_path(room), params: dup_params, as: :json }.not_to change(Video, :count)
      expect(response).to have_http_status(:unprocessable_content)

      json = response.parsed_body
      expect(json['duplicate']).to be(true)
      expect(json['existing_video_id']).to eq(existing.id)
    end

    it '不正なURL送信時は422とエラー配列を返すこと' do
      invalid_params = { video: { url: 'https://example.com', category_tag: 'moving' } }
      expect { post room_videos_path(room), params: invalid_params, as: :json }.not_to change(Video, :count)
      expect(response).to have_http_status(:unprocessable_content)
      expect(response.parsed_body['errors']).to be_present
    end
  end
end
