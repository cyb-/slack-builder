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

        def initialize(name, unicode: nil, **kwargs)
          @name = name&.to_s
          @unicode = unicode unless unicode.nil?
          super(**kwargs)
        end

        def to_h
          super.merge(name: @name).tap do |h|
            h[:unicode] = @unicode if defined?(@unicode)
          end
        end
      end
    end
  end
end
