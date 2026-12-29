# frozen_string_literal: true

require_relative '../divider'

module SlackBuilder
  module Blocks
    module DSL
      module Divider
        def divider(...)
          add Blocks::Divider.new(...)
        end
      end
    end
  end
end
