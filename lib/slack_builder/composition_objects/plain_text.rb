# frozen_string_literal: true

require_relative '../base/text_element'

module SlackBuilder
  module Elements
    module TextElements
      class PlainText < Base::TextElement
        TYPE = 'plain_text'

        def initialize(*args, emoji: true, **kwargs)
          @emoji = emoji
          super(*args, **kwargs)
        end

        def to_h
          super.merge(emoji: @emoji)
        end
      end
    end
  end
end
