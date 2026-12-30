# frozen_string_literal: true

require_relative 'element'

module SlackBuilder
  module Base
    class Block < Element
      attr_reader :block_id

      def initialize(block_id: nil)
        @block_id = block_id unless block_id.nil?
        super()
      end

      def to_h
        super.tap do |h|
          h[:block_id] = @block_id if defined?(@block_id)
        end
      end
    end
  end
end
