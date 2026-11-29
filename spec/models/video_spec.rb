require 'rails_helper'

RSpec.describe Video, type: :model do
  let(:yt_www) { %w[www youtube com].join('.') }
  let(:yt_mobile) { %w[m youtube com].join('.') }
  let(:yt_short) { %w[youtu be].join('.') }
  let(:sample_id) { 'dQw4w9WgXcQ' }

  describe 'YouTube URL正規表現バリデーション' do
    let(:room) { create(:room) }

    it '有効なYouTube URL形式をすべて許可すること' do
      valid_urls = [
        "https://#{yt_www}/watch?v=#{sample_id}",
        "https://#{yt_www}/watch?v=#{sample_id}&t=42s",
        "https://#{yt_mobile}/watch?v=#{sample_id}",
        "https://#{yt_short}/#{sample_id}?si=abcdef",
        "https://#{yt_www}/shorts/#{sample_id}",
        "https://#{yt_www}/embed/#{sample_id}",
        "https://#{yt_www}/live/#{sample_id}"
      ]

      valid_urls.each do |valid_url|
        expect(build(:video, room: room, url: valid_url)).to be_valid
      end
    end

    it '前後の空白を自動でトリムして保存できること' do
      video = create(:video, room: room, url: "  https://#{yt_short}/#{sample_id}  ")
      expect(video.url).to eq("https://#{yt_short}/#{sample_id}")
    end

    it '不正なURL形式は無効であること' do
      invalid_urls = ['', 'https://example.com', "https://#{yt_www}/", "https://#{yt_www}/watch?v=short"]
      invalid_urls.each do |invalid_url|
        expect(build(:video, room: room, url: invalid_url)).not_to be_valid
      end
    end
  end

  describe '#youtube_video_id と #thumbnail_url' do
    it '11文字の動画IDと公式サムネイルURLを返すこと' do
      video = build(:video, url: "https://#{yt_short}/#{sample_id}?si=test")
      expect(video.youtube_video_id).to eq(sample_id)
      expect(video.thumbnail_url).to end_with("/vi/#{sample_id}/hqdefault.jpg")
    end

    it '不正なURLの場合はnilを返すこと' do
      video = build(:video, url: 'invalid-url')
      expect(video.youtube_video_id).to be_nil
      expect(video.thumbnail_url).to be_nil
    end
  end

  describe '重複チェックとenum設定' do
    it '同一ルーム内での重複URLは無効であること' do
      room = create(:room)
      create(:video, room: room, url: "https://#{yt_short}/#{sample_id}")
      expect(build(:video, room: room, url: "https://#{yt_short}/#{sample_id}")).not_to be_valid
    end

    it '異なるルームであれば同一URLを登録できること' do
      url = "https://#{yt_short}/#{sample_id}"
      create(:video, room: create(:room), url: url)
      expect(build(:video, room: create(:room), url: url)).to be_valid
    end

    it 'category_tagのenumが正しく定義されていること' do
      expect(described_class.category_tags).to eq('hilarious' => 0, 'healing' => 1, 'moving' => 2)
    end
  end
end
