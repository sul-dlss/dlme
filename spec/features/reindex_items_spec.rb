# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Reindexing items', :js do
  let(:exhibit) { create(:exhibit) }
  let(:curator) { create(:exhibit_curator, exhibit: exhibit) }

  before do
    login_as curator
  end

  it 'monitors reindexing progress and starts a reindex with the button' do
    visit spotlight.admin_exhibit_catalog_path(exhibit)

    expect(page).to have_css('[data-behavior="progress-panel"] .index-status', visible: :all)

    click_link 'Reindex items'

    expect(page).to have_css('.alert', text: 'Reindexing all resources')
  end
end
