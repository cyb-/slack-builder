# frozen_string_literal: true

require_relative '../../elements/actions'

module SlackBuilder
  module Blocks
    module Actions
      def actions(...)
        add Elements::Actions.new(...) if block_given?
      end
    end
  end
end
