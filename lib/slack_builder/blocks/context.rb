# frozen_string_literal: true

require_relative '../elements/context'

module SlackBuilder
  module Blocks
    module Context
      def context(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add Elements::Context.new(*args, **kwargs, &blk)
      end
    end
  end
end
