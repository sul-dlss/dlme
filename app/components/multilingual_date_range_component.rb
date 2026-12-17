# frozen_string_literal: true

# Override the date range component to support multiple calendar systems
class MultilingualDateRangeComponent < ViewComponent::Base
  TICK_LABEL_KEYS = {
    'gregorian' => { negative: 'date.bce', positive: 'date.ce' },
    'hijri' => { negative: 'date.bh', positive: 'date.h' }
  }.freeze

  def initialize(facet_field:, layout: nil, classes: BlacklightRangeLimit.classes)
    super()

    @facet_field = facet_field
    @layout = layout == false ? Blacklight::FacetFieldNoLayoutComponent : Blacklight::FacetFieldComponent
    @classes = classes
  end

  def field_name
    @facet_field.key
  end

  ##
  # Builds out our data attributes used in the custom date range switcher
  # NOTE: In adding tests, we get the ActionController::UrlGenerationError: No route matches
  def date_range_switcher_query_paths
    other_field_name = facet_configuration[:configured_range_fields].find { |f| f[:field] != field_name }[:field]
    {
      other_field_name => helpers.search_facet_path(id: other_field_name),
      field_name => helpers.search_facet_path(id: field_name)
    }
  end

  # Localized year formats for the range limit chart's axis labels, interpolated by range_limit_tick_formatter.js
  def tick_labels
    TICK_LABEL_KEYS.fetch(field_type).transform_values { |key| t(key, year: '{year}') }
  end

  def field_type
    facet_configuration[:configured_range_fields].find { |f| f[:field] == field_name }[:type]
  end

  def facet_configuration
    @facet_field.facet_field
  end

  def range_limit_component
    BlacklightRangeLimit::RangeFacetComponent.new(facet_field: @facet_field, layout: false)
  end
end
