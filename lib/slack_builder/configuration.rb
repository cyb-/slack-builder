# frozen_string_literal: true

require_relative 'evaluator/delegating'

module SlackBuilder
  class Configuration
    attr_accessor :evaluator

    def initialize
      @evaluator = Evaluator::Delegating
    end
  end

  class << self
    attr_reader :configuration

    def configure
      yield configuration
    end
  end

  @configuration = Configuration.new
end
