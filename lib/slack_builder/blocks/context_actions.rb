# frozen_string_literal: true

require_relative '../elements/context_actions'

module SlackBuilder
  module Blocks
    module ContextActions
      def context_actions(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add Elements::ContextActions.new(*args, **kwargs, &blk)
      end
    end
  end
end
