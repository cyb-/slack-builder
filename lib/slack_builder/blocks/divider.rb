# frozen_string_literal: true

require_relative '../base/block'

module SlackBuilder
  module Blocks
    class Divider < Base::Block
      TYPE = 'divider'
    end
  end
end
