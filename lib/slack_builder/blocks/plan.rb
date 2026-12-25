# frozen_string_literal: true

require_relative '../elements/plan'

module SlackBuilder
  module Blocks
    module Plan
      def plan(*args, **kwargs, &blk)
        element = Elements::Plan.new(*args, **kwargs, &blk)
        add element unless [*args, *kwargs.values, blk].compact.empty?
      end
    end
  end
end
