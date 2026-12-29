# frozen_string_literal: true

require_relative '../base/element'
require_relative 'mixins/has_highlight_style'
require_relative 'mixins/has_text_style'

module SlackBuilder
  module RichTextElements
    class Broadcast < Base::Element
      include Mixins::HasTextStyle
      include Mixins::HasHighlightStyle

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
