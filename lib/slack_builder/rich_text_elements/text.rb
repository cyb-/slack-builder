# frozen_string_literal: true

require_relative '../base/text_element'
require_relative 'mixins/has_highlight_style'
require_relative 'mixins/has_text_style'

module SlackBuilder
  module RichTextElements
    class Text < Base::TextElement
      include Mixins::HasTextStyle
      include Mixins::HasHighlightStyle

      TYPE = 'text'

      def initialize(*args, code: false, **kwargs)
        super(*args, **kwargs)
        style.merge!(code: code)
      end
    end
  end
end
