# frozen_string_literal: true

require_relative '../base/element'
require_relative 'mixins/has_highlight_style'
require_relative 'mixins/has_text_style'

module SlackBuilder
  module RichTextElements
    class Tag < Base::Element
      include Mixins::HasTextStyle
      include Mixins::HasHighlightStyle

      TYPE = 'tag'

      def initialize(text, color: nil, **kwargs)
        @text = text
        @color = color.to_s unless color.nil?
        super(**kwargs)
      end

      def to_h
        super.merge(text: @text).tap do |h|
          h[:color] = @color if defined?(@color)
        end
      end
    end
  end
end
