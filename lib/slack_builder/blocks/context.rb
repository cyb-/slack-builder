# frozen_string_literal: true

require_relative '../base/block'
require_relative '../base/mixins/has_elements'
require_relative '../composition_objects/mrkdwn'
require_relative '../composition_objects/plain_text'
require_relative '../block_elements/image'

module SlackBuilder
  module Blocks
    class Context < Base::Block
      include Base::Mixins::HasElements

      TYPE = 'context'

      def image(...)
        add BlockElements::Image.new(...)
      end

      def mrkdwn(...)
        add CompositionObjects::Mrkdwn.new(...)
      end

      def plain_text(...)
        add CompositionObjects::PlainText.new(...)
      end
    end
  end
end
