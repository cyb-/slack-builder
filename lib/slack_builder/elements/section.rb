# frozen_string_literal: true

require_relative '../dsl'
require_relative '../evaluator'
require_relative 'base/element'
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

      class Slot
        include SlackBuilder::DSL

        private_class_method :new

        def self.build(&blk)
          new.tap { |slot| SlackBuilder::Evaluator.call(slot, &blk) }
        end

        def to_h
          @element.to_h
        end

        private

        def assign(element)
          raise ArgumentError, "Section #{self.class::KEY} accepts a single element" if defined?(@element)

          @element = element
        end
      end

      class Accessory < Slot
        KEY = 'accessory'

        def button(...)
          assign InteractiveElements::Button.new(...)
        end

        def image(...)
          assign Image.new(...)
        end
      end

      class Text < Slot
        KEY = 'text'

        def mrkdwn(...)
          assign TextElements::Markdown.new(...)
        end

        def plain_text(...)
          assign TextElements::PlainText.new(...)
        end
      end

      class Fields
        include Base::Concerns::Collection

        def mrkdwn(...)
          add TextElements::Markdown.new(...)
        end

        def plain_text(...)
          add TextElements::PlainText.new(...)
        end
      end

      def initialize(text = nil, verbatim: false, **kwargs, &blk)
        @text = TextElements::Markdown.new(text, verbatim: verbatim) unless text.nil?
        super(**kwargs)
        SlackBuilder::Evaluator.call(self, &blk) if blk
      end

      def to_h
        super.tap do |h|
          h[:text] = @text.to_h if defined?(@text)
          h[:fields] = @fields.to_a if defined?(@fields)
          h[:accessory] = @accessory.to_h if defined?(@accessory)
        end
      end

      def accessory(...)
        return unless block_given?
        raise ArgumentError, 'Section accessory is already set' if defined?(@accessory)

        @accessory = Accessory.build(...)
      end

      def text(...)
        return unless block_given?
        raise ArgumentError, 'Section text is already set' if defined?(@text)

        @text = Text.build(...)
      end

      def fields(...)
        return unless block_given?
        raise ArgumentError, 'Section fields are already set' if defined?(@fields)

        @fields = Fields.new(...)
      end
    end
  end
end
