# frozen_string_literal: true

require 'rails_helper'

RSpec.describe SearchBarComponent, type: :component do
  let(:rendered) { render_inline(described_class.new(url: '/catalog', params: {})) }

  it 'renders the form without grid column classes' do
    expect(rendered).to have_css('form.search-query-form')
    expect(rendered).to have_no_css('form.col-lg-8')
  end
end
