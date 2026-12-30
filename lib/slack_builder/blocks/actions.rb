# frozen_string_literal: true

require_relative '../base/block'
require_relative '../base/mixins/has_elements'
require_relative '../block_elements/button'

module SlackBuilder
  module Blocks
    class Actions < Base::Block
      include Base::Mixins::HasElements

      TYPE = 'actions'

      def button(...)
        add BlockElements::Button.new(...)
      end
    end
  end
end
