# frozen_string_literal: true

require_relative '../base/element'

module SlackBuilder
  module Blocks
    class Divider < Base::Element
      TYPE = 'divider'
    end
  end
end
