# frozen_string_literal: true

require_relative '../elements/container'

module SlackBuilder
  module Blocks
    module Container
      def container(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add Elements::Container.new(*args, **kwargs, &blk)
      end
    end
  end
end
