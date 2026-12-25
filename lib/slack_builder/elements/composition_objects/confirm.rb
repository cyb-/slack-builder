# frozen_string_literal: true

require_relative '../../dsl'
require_relative '../../error'
require_relative '../../evaluator'
require_relative '../base/slot'
require_relative '../text_elements/markdown'
require_relative '../text_elements/plain_text'

module SlackBuilder
  module Elements
    module CompositionObjects
      class Confirm
        include SlackBuilder::DSL

        class Text < Base::Slot
          LABEL = 'Confirm text'

          def mrkdwn(...)
            add TextElements::Markdown.new(...)
          end

          def plain_text(...)
            add TextElements::PlainText.new(...)
          end
        end

        def initialize(title, confirm:, deny:, text: nil, style: nil, &blk)
          @title = TextElements::PlainText.new(title)
          @text = TextElements::Markdown.new(text) unless text.nil?
          @confirm = TextElements::PlainText.new(confirm)
          @deny = TextElements::PlainText.new(deny)
          @style = style.to_s unless style.nil?
          SlackBuilder::Evaluator.call(self, &blk) if blk
        end

        def to_h
          { title: @title.to_h }.tap do |h|
            h[:text] = @text.to_h if defined?(@text)
            h[:confirm] = @confirm.to_h
            h[:deny] = @deny.to_h
            h[:style] = @style if defined?(@style)
          end
        end

        def text(*args, **kwargs, &blk)
          return if [*args, *kwargs.values, blk].compact.empty?
          raise SlackBuilder::Error, 'Confirm text is already set' if defined?(@text)
          raise SlackBuilder::Error, 'Confirm text accepts a string or a block, not both' if blk && ![*args, *kwargs.values].compact.empty?

          @text = blk ? Text.new(&blk) : TextElements::Markdown.new(*args, **kwargs)
        end
      end
    end
  end
end
