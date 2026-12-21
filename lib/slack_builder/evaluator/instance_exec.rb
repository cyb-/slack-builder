# frozen_string_literal: true

module SlackBuilder
  module Evaluator
    module InstanceExec
      def self.call(dsl, &blk)
        dsl.instance_exec(&blk)
      end
    end
  end
end
