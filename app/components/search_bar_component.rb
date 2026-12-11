# frozen_string_literal: true

# Blacklight 9 sizes the search bar with grid column classes, which squeeze it
# inside Spotlight's exhibit navbar. Render it without them.
class SearchBarComponent < Blacklight::SearchBarComponent
  def initialize(classes: %w[search-query-form], **)
    super
  end
end
