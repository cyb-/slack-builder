# frozen_string_literal: true

require_relative '../base/element'

module SlackBuilder
  module CompositionObjects
    class PlainText < Base::Element
      TYPE = 'plain_text'

      def initialize(text, emoji: true, **kwargs)
        @text = text
        @emoji = emoji
        super(**kwargs)
      end

      def to_h
        super.merge(text: @text, emoji: @emoji)
      end
    end
  end
end
