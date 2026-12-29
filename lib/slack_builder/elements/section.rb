# frozen_string_literal: true

require_relative '../dsl'
require_relative '../error'
require_relative '../evaluator'
require_relative 'base/element'
require_relative 'base/slot'
require_relative 'base/concerns/collection'
require_relative 'interactive_elements/button'
require_relative 'text_elements/markdown'
require_relative 'text_elements/plain_text'
require_relative 'image'

module SlackBuilder
  module Elements
    class Section < Base::Element
      include SlackBuilder::DSL

      TYPE = 'section'

      class Accessory < Base::Slot
        LABEL = 'Section accessory'

        def button(...)
          add InteractiveElements::Button.new(...)
        end

        def image(...)
          add Image.new(...)
        end
      end

      class Text < Base::Slot
        LABEL = 'Section text'

        def mrkdwn(...)
          add TextElements::Markdown.new(...)
        end

        def plain_text(...)
          add TextElements::PlainText.new(...)
        end
      end

      class Fields
        include Base::Concerns::Collection

        def to_a
          serialized_elements
        end

        def mrkdwn(...)
          add TextElements::Markdown.new(...)
        end

        def plain_text(...)
          add TextElements::PlainText.new(...)
        end
      end

      def initialize(text = nil, verbatim: false, expand: nil, **kwargs, &blk)
        @text = TextElements::Markdown.new(text, verbatim: verbatim) unless text.nil?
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

      def accessory(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?
        raise SlackBuilder::Error, 'Section accessory is already set' if defined?(@accessory)

        @accessory = Accessory.new(*args, **kwargs, &blk)
      end

      def text(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?
        raise SlackBuilder::Error, 'Section text is already set' if defined?(@text)
        raise SlackBuilder::Error, 'Section text accepts a string or a block, not both' if blk && ![*args, *kwargs.values].compact.empty?

        @text = blk ? Text.new(&blk) : TextElements::Markdown.new(*args, **kwargs)
      end

      def fields(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?
        raise SlackBuilder::Error, 'Section fields are already set' if defined?(@fields)

        @fields = Fields.new(*args, **kwargs, &blk)
      end
    end
  end
end
