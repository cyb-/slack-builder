# frozen_string_literal: true

require_relative '../../elements/plan'

module SlackBuilder
  module Blocks
    module DSL
      module Plan
        def plan(...)
          add Elements::Plan.new(...) if block_given?
        end
      end
    end
  end
end
