# frozen_string_literal: true

require_relative '../base/block'

module SlackBuilder
  module Blocks
    class Markdown < Base::Block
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
