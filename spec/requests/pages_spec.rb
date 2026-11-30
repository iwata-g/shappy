require 'rails_helper'

RSpec.describe 'Pages', type: :request do
  describe 'GET /' do
    it 'TOPページが正常に表示されること' do
      get root_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include('shappy')
    end
  end
end
