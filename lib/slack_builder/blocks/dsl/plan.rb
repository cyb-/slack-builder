# frozen_string_literal: true

require_relative '../plan'

module SlackBuilder
  module Blocks
    module DSL
      module Plan
        def plan(...)
          add Blocks::Plan.new(...) if block_given?
        end
      end
    end
  end
end
