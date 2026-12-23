# frozen_string_literal: true

require_relative '../dsl'
require_relative '../evaluator'
require_relative 'base/element'
require_relative 'base/slot'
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

      class Column
        class Header < Base::Slot
          LABEL = 'Table column'

          include Cells
        end

        def initialize(title = nil, align: nil, is_wrapped: nil, &blk)
          @header = header_cell(title, &blk)
          @align = align.to_s unless align.nil?
          @is_wrapped = is_wrapped unless is_wrapped.nil?
        end

        def header
          @header.to_h
        end

        def settings
          {}.tap do |h|
            h[:align] = @align if defined?(@align)
            h[:is_wrapped] = @is_wrapped if defined?(@is_wrapped)
          end
        end

        private

        def header_cell(title, &blk)
          raise ArgumentError, 'Table column header is already set' unless title.nil? || blk.nil?
          return RawText.new(title) unless title.nil?
          raise ArgumentError, 'Table column header is missing' if blk.nil?

          Header.build(&blk).tap do |header|
            raise ArgumentError, 'Table column header is missing' if header.empty?
          end
        end
      end

      class Row
        include Base::Concerns::Collection
        include Cells
      end

      def initialize(**kwargs, &blk)
        @columns = []
        @rows = []
        super(**kwargs)
        SlackBuilder::Evaluator.call(self, &blk) if blk
      end

      def to_h
        super.tap do |h|
          h[:rows] = @rows.map(&:to_a)
          h[:rows].unshift(@columns.map(&:header)) if @columns.any?
          h[:column_settings] = @columns.map(&:settings) if @columns.any? { |column| column.settings.any? }
        end
      end

      def column(...)
        @columns << Column.new(...)
      end

      def row(&blk)
        @rows << Row.new(&blk) if block_given?
      end
    end
  end
end
