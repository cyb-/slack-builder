# frozen_string_literal: true

require_relative '../base/element'
require_relative '../base/mixins/has_elements'
require_relative '../composition_objects/mrkdwn'
require_relative '../composition_objects/plain_text'
require_relative 'image'

module SlackBuilder
  module Elements
    class Context < Base::Element
      include Base::Mixins::HasElements

      TYPE = 'context'

      def image(...)
        add Image.new(...)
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
