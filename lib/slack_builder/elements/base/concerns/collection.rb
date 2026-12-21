# frozen_string_literal: true

require_relative '../../../dsl'
require_relative '../../../evaluator'
require_relative '../element'

module SlackBuilder
  module Elements
    module Base
      module Concerns
        module Collection
          include SlackBuilder::DSL

          def initialize(*args, **kwargs, &blk)
            @elements = []
            super(*args, **kwargs)
            append(&blk)
          end

          def to_a
            @elements.map(&:to_h)
          end

          def to_ary
            to_a
          end

          def empty?
            @elements.empty?
          end

          def any?
            !empty?
          end

          def append(&blk)
            SlackBuilder::Evaluator.call(self, &blk) if block_given?
          end

          private

          def add(element)
            raise ArgumentError, 'Invalid element' unless element.is_a?(Element)

            @elements << element
            element
          end
        end
      end
    end
  end
end
