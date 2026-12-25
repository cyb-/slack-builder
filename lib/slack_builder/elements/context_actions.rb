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

      def feedback_buttons(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add InteractiveElements::FeedbackButtons.new(*args, **kwargs, &blk)
      end

      def icon_button(...)
        add InteractiveElements::IconButton.new(...)
      end
    end
  end
end
