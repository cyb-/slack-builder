# frozen_string_literal: true

require_relative '../base/element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class Color < Base::Element
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'color'

        def initialize(value, ...)
          @value = value&.to_s
          super(...)
        end

        def to_h
          super.merge(value: @value)
        end
      end
    end
  end
end
