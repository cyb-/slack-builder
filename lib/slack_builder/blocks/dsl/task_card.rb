# frozen_string_literal: true

require_relative '../task_card'

module SlackBuilder
  module Blocks
    module DSL
      module TaskCard
        def task_card(...)
          add Blocks::TaskCard.new(...)
        end
      end
    end
  end
end
