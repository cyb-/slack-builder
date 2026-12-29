# frozen_string_literal: true

require_relative '../elements/rich_text'

module SlackBuilder
  module Blocks
    module RichText
      def rich_text(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add Elements::RichText.new(*args, **kwargs, &blk)
      end
    end
  end
end
