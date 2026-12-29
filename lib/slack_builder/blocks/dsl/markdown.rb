# frozen_string_literal: true

require_relative '../markdown'

module SlackBuilder
  module Blocks
    module DSL
      module Markdown
        def markdown(...)
          add Blocks::Markdown.new(...)
        end
      end
    end
  end
end
