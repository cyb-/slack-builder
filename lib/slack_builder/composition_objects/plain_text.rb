# frozen_string_literal: true

require_relative '../base/element'

module SlackBuilder
  module CompositionObjects
    class PlainText < Base::Element
      TYPE = 'plain_text'

      def initialize(text, emoji: true)
        @text = text
        @emoji = emoji
        super()
      end

      def to_h
        super.merge(text: @text, emoji: @emoji)
      end
    end
  end
end
