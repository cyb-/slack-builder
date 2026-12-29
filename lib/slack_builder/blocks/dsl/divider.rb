# frozen_string_literal: true

require_relative '../../elements/divider'

module SlackBuilder
  module Blocks
    module Divider
      def divider(...)
        add Elements::Divider.new(...)
      end
    end
  end
end
