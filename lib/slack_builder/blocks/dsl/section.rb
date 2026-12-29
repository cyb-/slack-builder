# frozen_string_literal: true

require_relative '../section'

module SlackBuilder
  module Blocks
    module DSL
      module Section
        def section(...)
          add Blocks::Section.new(...)
        end
      end
    end
  end
end
