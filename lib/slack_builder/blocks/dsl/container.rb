# frozen_string_literal: true

require_relative '../../elements/container'

module SlackBuilder
  module Blocks
    module DSL
      module Container
        def container(...)
          add Elements::Container.new(...) if block_given?
        end
      end
    end
  end
end
