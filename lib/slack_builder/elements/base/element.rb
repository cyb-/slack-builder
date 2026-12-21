# frozen_string_literal: true

require_relative 'concerns/serializable'

module SlackBuilder
  module Elements
    module Base
      class Element
        include Concerns::Serializable

        attr_reader :block_id

        def initialize(block_id: nil)
          @block_id = block_id unless block_id.nil?
        end

        def type
          self.class::TYPE
        end

        def to_h
          { type: type, block_id: block_id }.compact
        end
      end
    end
  end
end
