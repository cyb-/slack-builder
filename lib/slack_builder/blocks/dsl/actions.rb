# frozen_string_literal: true

require_relative '../actions'

module SlackBuilder
  module Blocks
    module DSL
      module Actions
        def actions(...)
          add Blocks::Actions.new(...) if block_given?
        end
      end
    end
  end
end
