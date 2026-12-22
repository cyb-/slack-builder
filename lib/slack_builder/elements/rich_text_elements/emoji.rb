# frozen_string_literal: true

require_relative '../base/element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class Emoji < Base::Element
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'emoji'

        def initialize(name, ...)
          @name = name&.to_s
          super(...)
        end

        def to_h
          super.merge(name: @name)
        end
      end
    end
  end
end
