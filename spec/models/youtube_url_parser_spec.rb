require 'rails_helper'

RSpec.describe YoutubeUrlParser do
  let(:yt_www) { %w[www youtube com].join('.') }
  let(:yt_short) { %w[youtu be].join('.') }

  describe '.extract_id & .valid?' do
    it '有効なYouTube URLから11文字の動画IDを抽出しvalid?がtrueになること' do
      url = "https://#{yt_short}/dQw4w9WgXcQ?si=share"
      expect(described_class.extract_id(url)).to eq('dQw4w9WgXcQ')
      expect(described_class.valid?(url)).to be(true)
    end

    it '不正なURLの場合はnilを返しvalid?がfalseになること' do
      expect(described_class.extract_id("https://#{yt_www}/")).to be_nil
      expect(described_class.valid?('https://example.com')).to be(false)
    end
  end
end
