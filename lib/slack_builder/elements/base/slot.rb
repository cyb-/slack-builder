# frozen_string_literal: true

require_relative '../../dsl'
require_relative '../../error'
require_relative '../../evaluator'

module SlackBuilder
  module Elements
    module Base
      class Slot
        include SlackBuilder::DSL

        def initialize(&blk)
          SlackBuilder::Evaluator.call(self, &blk) if blk
        end

        def to_h
          @element.to_h
        end

        def empty?
          !defined?(@element)
        end

        private

        def add(element)
          raise SlackBuilder::Error, "#{self.class::LABEL} accepts a single element" if defined?(@element)

          @element = element
        end
      end
    end
  end
end
