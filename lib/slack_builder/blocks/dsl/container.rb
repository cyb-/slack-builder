# frozen_string_literal: true

require_relative '../container'

module SlackBuilder
  module Blocks
    module DSL
      module Container
        def container(...)
          add Blocks::Container.new(...) if block_given?
        end
      end
    end
  end
end
