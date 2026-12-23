# frozen_string_literal: true

require_relative 'base/element'
require_relative 'base/concerns/has_elements'
require_relative 'interactive_elements/feedback_buttons'
require_relative 'interactive_elements/icon_button'

module SlackBuilder
  module Elements
    class ContextActions < Base::Element
      include Base::Concerns::HasElements

      TYPE = 'context_actions'

      def feedback_buttons(...)
        add InteractiveElements::FeedbackButtons.new(...) if block_given?
      end

      def icon_button(...)
        add InteractiveElements::IconButton.new(...)
      end
    end
  end
end
