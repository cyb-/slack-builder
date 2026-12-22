# frozen_string_literal: true

require_relative '../../dsl'
require_relative '../../evaluator'

module SlackBuilder
  module Elements
    module Base
      class Slot
        include SlackBuilder::DSL

        private_class_method :new

        def self.build(&blk)
          new.tap { |slot| SlackBuilder::Evaluator.call(slot, &blk) }
        end

        def to_h
          @element.to_h
        end

        def empty?
          !defined?(@element)
        end

        private

        def add(element)
          raise ArgumentError, "#{self.class::LABEL} accepts a single element" if defined?(@element)

          @element = element
        end
      end
    end
  end
end
