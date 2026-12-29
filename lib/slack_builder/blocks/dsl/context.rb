# frozen_string_literal: true

require_relative '../context'

module SlackBuilder
  module Blocks
    module DSL
      module Context
        def context(...)
          add Blocks::Context.new(...) if block_given?
        end
      end
    end
  end
end
