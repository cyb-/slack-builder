# frozen_string_literal: true

require_relative '../../elements/header'

module SlackBuilder
  module Blocks
    module Header
      def header(...)
        add Elements::Header.new(...)
      end
    end
  end
end
