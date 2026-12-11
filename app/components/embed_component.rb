# frozen_string_literal: true

# Shows the media on the Blacklight show page
class EmbedComponent < ViewComponent::Base
  def initialize(presenter:, **)
    super()
    @presenter = presenter
  end

  attr_reader :presenter

  delegate :document, :thumbnail, to: :presenter
  delegate :render_document_partial, to: :helpers
end
