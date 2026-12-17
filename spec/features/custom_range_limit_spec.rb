# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Custom range limit functionality', js: true do
  let(:exhibit) { create(:exhibit) }
  let(:curator) { create(:exhibit_curator, exhibit: exhibit) }
  let(:resource) { DlmeJson.new(json: iiif_single_image_fixture.read, metadata: metadata, exhibit: exhibit) }
  let(:iiif_single_image_fixture) { file_fixture('json/iiif-single-image.json') }
  let(:metadata) do
    { 'traject_context_command_line.filename' => iiif_single_image_fixture.to_path,
      'traject_context_source' => 'dlme_json_resource_spec' }
  end

  before do
    perform_enqueued_jobs do
      resource.save_and_index
    end
    login_as curator
  end

  it 'has a customized togglable range limit, defaulting to Gregorian' do
    visit spotlight.search_exhibit_catalog_path(exhibit, q: '*')
    expect(page).to have_css '.facet-limit.blacklight-cho_date_range_norm_isim'
    expect(page).to have_no_css '.facet-limit.blacklight-cho_date_range_hijri_isim'
    find('.facet-limit.blacklight-cho_date_range_norm_isim').click
    expect(page).to have_css '#selected_range_field_cho_date_range_norm_isim[checked="checked"]'
    expect(page).to have_css '[data-range-tick-labels=\'{"negative":"{year} BCE","positive":"{year} CE"}\']'
  end

  it 'switches the range limit to the Hijri calendar' do
    visit spotlight.search_exhibit_catalog_path(exhibit, q: '*')
    find('.facet-limit.blacklight-cho_date_range_norm_isim').click
    expect(page).to have_field 'range[cho_date_range_norm_isim][begin]'
    find_by_id('selected_range_field_cho_date_range_hijri_isim').click
    expect(page).to have_field 'range[cho_date_range_hijri_isim][begin]'
    expect(page).to have_no_field 'range[cho_date_range_norm_isim][begin]'
    expect(page).to have_css '.blacklight-range-limit-chart'
    expect(page).to have_css '[data-range-tick-labels=\'{"negative":"{year} BH","positive":"{year} H"}\']'
  end

  it 'custom data attributes needed are available' do
    visit spotlight.search_exhibit_catalog_path(exhibit, q: '*')
    expect(page).to have_css '.facet-limit.blacklight-cho_date_range_norm_isim'
    expect(page).to have_no_css '.facet-limit.blacklight-cho_date_range_hijri_isim'
    find('.facet-limit.blacklight-cho_date_range_norm_isim').click
    expect(page).to have_css '[data-date-range-selector-paths-value*="/catalog/facet/cho_date_range_hijri_isim?q=%2A"]'
    expect(page).to have_css '[data-date-range-selector-paths-value*="/catalog/facet/cho_date_range_norm_isim?q=%2A"]'
  end

  it 'range limit panel attribute is set removing current range field' do
    visit spotlight.search_exhibit_catalog_path(
      exhibit,
      q: '*', range: { cho_date_range_norm_isim: { begin: 0, end: 2020 } }
    )
    expect(page).to have_css '[data-date-range-selector-paths-value*="/catalog/facet/cho_date_range_hijri_isim?q=%2A"]'
  end

  it 'Hijri is displayed when that range exists' do
    visit spotlight.search_exhibit_catalog_path(
      exhibit,
      q: '*', range: { cho_date_range_hijri_isim: { begin: 1384, end: 1387 } }
    )

    expect(page).to have_css '.facet-limit.blacklight-cho_date_range_hijri_isim'

    expect(page).to have_no_css '.facet-limit.blacklight-cho_date_range_norm_isim'
    find('.facet-limit.blacklight-cho_date_range_hijri_isim').click

    expect(page).to have_css '#selected_range_field_cho_date_range_hijri_isim[checked="checked"]'
  end

  it 'switches the range limit back to the Gregorian calendar' do
    visit spotlight.search_exhibit_catalog_path(
      exhibit,
      q: '*', range: { cho_date_range_hijri_isim: { begin: 1384, end: 1387 } }
    )
    find('.facet-limit.blacklight-cho_date_range_hijri_isim').click
    find_by_id('selected_range_field_cho_date_range_norm_isim').click
    expect(page).to have_field 'range[cho_date_range_norm_isim][begin]'
    expect(page).to have_no_field 'range[cho_date_range_hijri_isim][begin]'
  end
end
