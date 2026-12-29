# frozen_string_literal: true

require_relative '../base/element'
require_relative '../composition_objects/plain_text'

module SlackBuilder
  module Elements
    class Header < Base::Element
      TYPE = 'header'

      def initialize(text, emoji: true, level: nil, **kwargs)
        @text = CompositionObjects::PlainText.new(text, emoji: emoji)
        @level = level unless level.nil?
        super(**kwargs)
      end

      def to_h
        super.merge(text: @text.to_h).tap do |h|
          h[:level] = @level if defined?(@level)
        end
      end
    end
  end
end
