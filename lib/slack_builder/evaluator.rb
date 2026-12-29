# frozen_string_literal: true

require_relative 'configuration'
require_relative 'evaluator/delegating'
require_relative 'evaluator/instance_exec'

module SlackBuilder
  module Evaluator
    def self.call(dsl, &blk)
      return blk.call(dsl) unless blk.arity.zero?

      SlackBuilder.configuration.evaluator.call(dsl, &blk)
    end
  end
end
