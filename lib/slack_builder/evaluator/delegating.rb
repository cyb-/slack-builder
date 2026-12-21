# frozen_string_literal: true

module SlackBuilder
  module Evaluator
    module Delegating
      def self.call(dsl, &blk)
        dsl.dsl_eval(&blk)
      end
    end
  end
end
