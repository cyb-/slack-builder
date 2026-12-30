# frozen_string_literal: true

require_relative 'mixins/serializable'

module SlackBuilder
  module Base
    class Element
      include Mixins::Serializable

      def type
        self.class::TYPE
      end

      def to_h
        { type: type }
      end
    end
  end
end
