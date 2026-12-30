# frozen_string_literal: true

require_relative '../dsl'
require_relative '../evaluator'
require_relative '../base/block'
require_relative '../base/slot'
require_relative '../base/mixins/appendable'
require_relative '../block_elements/button'
require_relative '../composition_objects/mrkdwn'
require_relative '../composition_objects/plain_text'
require_relative '../block_elements/image'

module SlackBuilder
  module Blocks
    class Section < Base::Block
      include SlackBuilder::DSL

      TYPE = 'section'

      class Accessory < Base::Slot
        LABEL = 'Section accessory'

        def button(...)
          add BlockElements::Button.new(...)
        end

        def image(...)
          add BlockElements::Image.new(...)
        end
      end

      class Text < Base::Slot
        LABEL = 'Section text'

        def mrkdwn(...)
          add CompositionObjects::Mrkdwn.new(...)
        end

        def plain_text(...)
          add CompositionObjects::PlainText.new(...)
        end
      end

      class Fields
        include Base::Mixins::Appendable

        def to_a
          serialized_elements
        end

        def mrkdwn(...)
          add CompositionObjects::Mrkdwn.new(...)
        end

        def plain_text(...)
          add CompositionObjects::PlainText.new(...)
        end
      end

      def initialize(text = nil, verbatim: false, expand: nil, **kwargs, &blk)
        @text = CompositionObjects::Mrkdwn.new(text, verbatim: verbatim) unless text.nil?
        @expand = expand unless expand.nil?
        super(**kwargs)
        SlackBuilder::Evaluator.call(self, &blk) if blk
      end

      def to_h
        super.tap do |h|
          h[:text] = @text.to_h if defined?(@text)
          h[:fields] = @fields.to_a if defined?(@fields)
          h[:accessory] = @accessory.to_h if defined?(@accessory)
          h[:expand] = @expand if defined?(@expand)
        end
      end

      def accessory(...)
        return unless block_given?
        raise ArgumentError, 'Section accessory is already set' if defined?(@accessory)

        @accessory = Accessory.build(...)
      end

      def text(*args, **kwargs, &blk)
        return if [*args, *kwargs, blk].none?
        raise ArgumentError, 'Section text is already set' if defined?(@text)
        raise ArgumentError, 'Section text accepts a string or a block, not both' if blk && (args.any? || kwargs.any?)

        @text = blk ? Text.build(&blk) : CompositionObjects::Mrkdwn.new(*args, **kwargs)
      end

      def fields(...)
        return unless block_given?
        raise ArgumentError, 'Section fields are already set' if defined?(@fields)

        @fields = Fields.new(...)
      end
    end
  end
end
