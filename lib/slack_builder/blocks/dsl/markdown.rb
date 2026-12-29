# frozen_string_literal: true

require_relative '../../elements/markdown'

module SlackBuilder
  module Blocks
    module DSL
      module Markdown
        def markdown(...)
          add Elements::Markdown.new(...)
        end
      end
    end
  end
end
