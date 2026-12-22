# frozen_string_literal: true

require_relative '../dsl'
require_relative '../evaluator'
require_relative 'base/element'
require_relative 'base/concerns/collection'
require_relative 'rich_text'

module SlackBuilder
  module Elements
    class Table < Base::Element
      include SlackBuilder::DSL

      TYPE = 'table'

      class RawText < Base::Element
        TYPE = 'raw_text'

        def initialize(text)
          @text = text
          super()
        end

        def to_h
          super.merge(text: @text)
        end
      end

      class RawNumber < Base::Element
        TYPE = 'raw_number'

        def initialize(value, text:)
          @value = value
          @text = text
          super()
        end

        def to_h
          super.merge(value: @value, text: @text)
        end
      end

      module Cells
        def raw_number(...)
          add RawNumber.new(...)
        end

        def raw_text(...)
          add RawText.new(...)
        end

        def rich_text(&blk)
          add RichText.new(&blk) if block_given?
        end
      end

      class Row
        include Base::Concerns::Collection
        include Cells
      end

      def initialize(**kwargs, &blk)
        @rows = []
        super(**kwargs)
        SlackBuilder::Evaluator.call(self, &blk) if blk
      end

      def to_h
        super.tap do |h|
          h[:rows] = @rows.map(&:to_a)
        end
      end

      def row(&blk)
        @rows << Row.new(&blk) if block_given?
      end
    end
  end
end
