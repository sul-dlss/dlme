# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Spotlight::Etl::Context, '.error_reporter' do
  subject(:reporter) { described_class.error_reporter }

  let(:exception) { RuntimeError.new('boom') }

  before do
    allow(Honeybadger).to receive(:notify)
  end

  context 'when the data is a JSON string (as passed by Spotlight::Etl::SolrLoader)' do
    let(:data) { { id: 'penn-museum-289975' }.to_json }

    it 'wraps the data in a hash' do
      reporter.call(nil, exception, data)

      expect(Honeybadger).to have_received(:notify).with(exception, context: { data: }, tags: ['etl'])
    end

    it 'does not raise when reported to Honeybadger' do
      allow(Honeybadger).to receive(:notify).and_call_original

      expect { reporter.call(nil, exception, data) }.not_to raise_error
    end
  end

  context 'when the data is a hash' do
    let(:data) { { id: 'penn-museum-289975' } }

    it 'passes the data through as the context' do
      reporter.call(nil, exception, data)

      expect(Honeybadger).to have_received(:notify).with(exception, context: data, tags: ['etl'])
    end
  end
end
