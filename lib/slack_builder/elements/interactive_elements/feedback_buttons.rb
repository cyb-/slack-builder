# frozen_string_literal: true

require_relative '../../dsl'
require_relative '../../error'
require_relative '../../evaluator'
require_relative '../base/element'
require_relative '../text_elements/plain_text'

module SlackBuilder
  module Elements
    module InteractiveElements
      class FeedbackButtons < Base::Element
        include SlackBuilder::DSL

        TYPE = 'feedback_buttons'

        class Button
          def initialize(text, value:, emoji: true, accessibility_label: nil)
            @text = TextElements::PlainText.new(text, emoji: emoji)
            @value = value
            @accessibility_label = accessibility_label unless accessibility_label.nil?
          end

          def to_h
            { text: @text.to_h, value: @value }.tap do |h|
              h[:accessibility_label] = @accessibility_label if defined?(@accessibility_label)
            end
          end
        end

        def initialize(action_id: nil, disabled: nil, disabled_reason: nil, **kwargs, &blk)
          @action_id = action_id unless action_id.nil?
          @disabled = disabled unless disabled.nil?
          @disabled_reason = TextElements::PlainText.new(disabled_reason) unless disabled_reason.nil?
          super(**kwargs)
          SlackBuilder::Evaluator.call(self, &blk) if blk
        end

        def to_h
          super.tap do |h|
            h[:action_id] = @action_id if defined?(@action_id)
            h[:positive_button] = @positive_button.to_h if defined?(@positive_button)
            h[:negative_button] = @negative_button.to_h if defined?(@negative_button)
            h[:disabled] = @disabled if defined?(@disabled)
            h[:disabled_reason] = @disabled_reason.to_h if defined?(@disabled_reason)
          end
        end

        def positive_button(...)
          raise SlackBuilder::Error, 'Feedback buttons positive_button is already set' if defined?(@positive_button)

          @positive_button = Button.new(...)
        end

        def negative_button(...)
          raise SlackBuilder::Error, 'Feedback buttons negative_button is already set' if defined?(@negative_button)

          @negative_button = Button.new(...)
        end
      end
    end
  end
end
