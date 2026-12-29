# frozen_string_literal: true

require_relative '../../dsl'
require_relative '../../error'
require_relative '../../evaluator'
require_relative '../base/element'
require_relative '../composition_objects/confirm'
require_relative '../text_elements/plain_text'

module SlackBuilder
  module Elements
    module InteractiveElements
      class Button < Base::Element
        include SlackBuilder::DSL

        TYPE = 'button'

        def initialize(text, url: nil, style: nil, emoji: true, action_id: nil, value: nil, accessibility_label: nil,
                       agent_prompt: nil, agent_prompt_display: nil, visible_to_user_ids: nil, disabled: nil,
                       disabled_reason: nil, **kwargs, &blk)
          @text = TextElements::PlainText.new(text, emoji: emoji)
          @url = url unless url.nil?
          @style = style.to_s unless style.nil?
          @action_id = action_id unless action_id.nil?
          @value = value unless value.nil?
          @accessibility_label = accessibility_label unless accessibility_label.nil?
          @agent_prompt = agent_prompt unless agent_prompt.nil?
          @agent_prompt_display = agent_prompt_display unless agent_prompt_display.nil?
          @visible_to_user_ids = visible_to_user_ids unless visible_to_user_ids.nil?
          @disabled = disabled unless disabled.nil?
          @disabled_reason = TextElements::PlainText.new(disabled_reason) unless disabled_reason.nil?
          super(**kwargs)
          SlackBuilder::Evaluator.call(self, &blk) if blk
        end

        def to_h
          super.merge(text: @text.to_h).tap do |h|
            h[:url] = @url if defined?(@url)
            h[:style] = @style if defined?(@style)
            h[:action_id] = @action_id if defined?(@action_id)
            h[:value] = @value if defined?(@value)
            h[:accessibility_label] = @accessibility_label if defined?(@accessibility_label)
            h[:agent_prompt] = @agent_prompt if defined?(@agent_prompt)
            h[:agent_prompt_display] = @agent_prompt_display if defined?(@agent_prompt_display)
            h[:visible_to_user_ids] = @visible_to_user_ids if defined?(@visible_to_user_ids)
            h[:disabled] = @disabled if defined?(@disabled)
            h[:disabled_reason] = @disabled_reason.to_h if defined?(@disabled_reason)
            h[:confirm] = @confirm.to_h if defined?(@confirm)
          end
        end

        def confirm(...)
          raise SlackBuilder::Error, 'Button confirm is already set' if defined?(@confirm)

          @confirm = CompositionObjects::Confirm.new(...)
        end
      end
    end
  end
end
