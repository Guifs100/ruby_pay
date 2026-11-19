require 'rails_helper'

RSpec.describe 'Authentication', type: :request do
  let(:user) { create(:user, email: 'guilherme@rubypay.com', password: 'password123') }

  describe 'POST /signup' do
    let(:valid_params) do
      {
        user: {
          name: 'Guilherme',
          email: 'novo@rubypay.com',
          password: 'password123',
          role: 'seller'
        }
      }
    end

    it 'creates a new user and returns 201' do
      expect {
        post '/signup', params: valid_params, as: :json
      }.to change(User, :count).by(1)

      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)
      expect(json['user']['email']).to eq('novo@rubypay.com')
      expect(json['user']['role']).to eq('seller')
    end
  end

  describe 'POST /login' do
    it 'authenticates user and returns JWT in Authorization header' do
      post '/login', params: { user: { email: user.email, password: 'password123' } }, as: :json

      expect(response).to have_http_status(:ok)
      expect(response.headers['Authorization']).to be_present
      expect(response.headers['Authorization']).to start_with('Bearer ')
    end

    it 'rejects invalid credentials' do
      post '/login', params: { user: { email: user.email, password: 'wrong' } }, as: :json

      expect(response).to have_http_status(:unauthorized)
      expect(response.headers['Authorization']).to be_nil
    end
  end

  describe 'DELETE /logout' do
    it 'revokes the JWT token by rotating jti' do
      post '/login', params: { user: { email: user.email, password: 'password123' } }, as: :json
      token = response.headers['Authorization']
      old_jti = user.reload.jti

      delete '/logout', headers: { 'Authorization' => token }, as: :json

      expect(response).to have_http_status(:ok)
      expect(user.reload.jti).not_to eq(old_jti)
    end
  end
end
