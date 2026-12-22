# frozen_string_literal: true

require_relative '../base/text_element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class Tag < Base::TextElement
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'tag'

        def initialize(text, color: nil, **kwargs)
          @color = color.to_s unless color.nil?
          super(text, **kwargs)
        end

        def to_h
          super.tap do |h|
            h[:color] = @color if defined?(@color)
          end
        end
      end
    end
  end
end
