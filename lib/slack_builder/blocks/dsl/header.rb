# frozen_string_literal: true

require_relative '../header'

module SlackBuilder
  module Blocks
    module DSL
      module Header
        def header(...)
          add Blocks::Header.new(...)
        end
      end
    end
  end
end
