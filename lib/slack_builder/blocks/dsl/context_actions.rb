# frozen_string_literal: true

require_relative '../../elements/context_actions'

module SlackBuilder
  module Blocks
    module DSL
      module ContextActions
        def context_actions(...)
          add Elements::ContextActions.new(...) if block_given?
        end
      end
    end
  end
end
