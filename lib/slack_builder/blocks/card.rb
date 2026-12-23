# frozen_string_literal: true

require_relative '../elements/card'

module SlackBuilder
  module Blocks
    module Card
      def card(...)
        add Elements::Card.new(...)
      end
    end
  end
end
