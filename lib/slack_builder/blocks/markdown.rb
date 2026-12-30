# frozen_string_literal: true

require_relative '../base/element'

module SlackBuilder
  module Blocks
    class Markdown < Base::Element
      TYPE = 'markdown'

      def initialize(text, **kwargs)
        @text = text
        super(**kwargs)
      end

      def to_h
        super.merge(text: @text)
      end
    end
  end
end
