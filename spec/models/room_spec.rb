require 'rails_helper'

RSpec.describe Room, type: :model do
  describe 'UUID自動生成（token）' do
    it '作成時にUUID形式のtokenが自動生成されること' do
      room = Room.create!
      expect(room.token).to match(/\A[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}\z/)
    end

    it 'あらかじめtokenが指定されている場合は上書きされないこと' do
      custom_token = '12345678-1234-1234-1234-1234567890ab'
      room = Room.create!(token: custom_token)
      expect(room.token).to eq(custom_token)
    end
  end

  describe 'バリデーションと関連付け' do
    it '重複したtokenは無効であること' do
      existing = create(:room)
      duplicate = build(:room, token: existing.token)
      expect(duplicate).not_to be_valid
    end

    it 'to_paramがtokenを返すこと' do
      room = create(:room)
      expect(room.to_param).to eq(room.token)
    end

    it 'ルームを削除すると紐づく動画も削除されること' do
      room = create(:room)
      create(:video, room: room)
      expect { room.destroy }.to change(Video, :count).by(-1)
    end
  end
end
