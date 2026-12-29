# frozen_string_literal: true

require_relative '../elements/actions'

module SlackBuilder
  module Blocks
    module Actions
      def actions(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add Elements::Actions.new(*args, **kwargs, &blk)
      end
    end
  end
end
