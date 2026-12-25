# frozen_string_literal: true

require_relative '../elements/section'

module SlackBuilder
  module Blocks
    module Section
      def section(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add Elements::Section.new(*args, **kwargs, &blk)
      end
    end
  end
end
