# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'exhibit home page' do
  let(:exhibit) { create(:exhibit) }

  it 'renders HTML' do
    get "/#{exhibit.slug}"
    expect(response).to have_http_status(:ok)
  end

  it 'returns 406 for JSON requests' do
    get "/#{exhibit.slug}", headers: { 'Accept' => 'application/json' }
    expect(response).to have_http_status(:not_acceptable)
  end
end
