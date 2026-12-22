# frozen_string_literal: true

require_relative '../base/element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class Broadcast < Base::Element
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'broadcast'

        def initialize(range, ...)
          @range = range&.to_s
          super(...)
        end

        def to_h
          super.merge(range: @range)
        end
      end
    end
  end
end
