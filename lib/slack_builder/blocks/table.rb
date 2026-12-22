# frozen_string_literal: true

require_relative '../elements/table'

module SlackBuilder
  module Blocks
    module Table
      def table(...)
        add Elements::Table.new(...) if block_given?
      end
    end
  end
end
