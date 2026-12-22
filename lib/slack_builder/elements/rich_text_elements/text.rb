# frozen_string_literal: true

require_relative '../base/text_element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class Text < Base::TextElement
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'text'

        def initialize(*args, code: false, **kwargs)
          super(*args, **kwargs)
          style.merge!(code: code)
        end
      end
    end
  end
end
