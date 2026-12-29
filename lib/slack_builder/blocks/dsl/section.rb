# frozen_string_literal: true

require_relative '../../elements/section'

module SlackBuilder
  module Blocks
    module DSL
      module Section
        def section(...)
          add Elements::Section.new(...)
        end
      end
    end
  end
end
