# frozen_string_literal: true

require_relative '../base/element'
require_relative 'mixins/has_highlight_style'
require_relative 'mixins/has_text_style'

module SlackBuilder
  module RichTextElements
    class Text < Base::Element
      include Mixins::HasTextStyle
      include Mixins::HasHighlightStyle

      TYPE = 'text'

      def initialize(text, code: false, **kwargs)
        @text = text
        super(**kwargs)
        style.merge!(code: code)
      end

      def to_h
        super.merge(text: @text)
      end
    end
  end
end
