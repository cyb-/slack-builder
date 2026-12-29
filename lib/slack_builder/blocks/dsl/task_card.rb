# frozen_string_literal: true

require_relative '../../elements/task_card'

module SlackBuilder
  module Blocks
    module DSL
      module TaskCard
        def task_card(...)
          add Elements::TaskCard.new(...)
        end
      end
    end
  end
end
