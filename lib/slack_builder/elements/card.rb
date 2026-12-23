# frozen_string_literal: true

require_relative '../dsl'
require_relative '../evaluator'
require_relative 'base/element'
require_relative 'base/slot'
require_relative 'base/concerns/collection'
require_relative 'composition_objects/slack_icon'
require_relative 'image'
require_relative 'interactive_elements/button'
require_relative 'text_elements/markdown'
require_relative 'text_elements/plain_text'

module SlackBuilder
  module Elements
    class Card < Base::Element
      include SlackBuilder::DSL

      TYPE = 'card'

      class Title < Base::Slot
        LABEL = 'Card title'

        def mrkdwn(...)
          add TextElements::Markdown.new(...)
        end

        def plain_text(...)
          add TextElements::PlainText.new(...)
        end
      end

      class Subtitle < Base::Slot
        LABEL = 'Card subtitle'

        def mrkdwn(...)
          add TextElements::Markdown.new(...)
        end

        def plain_text(...)
          add TextElements::PlainText.new(...)
        end
      end

      class Body < Base::Slot
        LABEL = 'Card body'

        def mrkdwn(...)
          add TextElements::Markdown.new(...)
        end

        def plain_text(...)
          add TextElements::PlainText.new(...)
        end
      end

      class Subtext < Base::Slot
        LABEL = 'Card subtext'

        def mrkdwn(...)
          add TextElements::Markdown.new(...)
        end

        def plain_text(...)
          add TextElements::PlainText.new(...)
        end
      end

      class Actions
        include Base::Concerns::Collection

        def button(...)
          add InteractiveElements::Button.new(...)
        end
      end

      def initialize(title: nil, subtitle: nil, body: nil, subtext: nil, slack_icon: nil, **kwargs, &blk)
        @title = TextElements::Markdown.new(title) unless title.nil?
        @subtitle = TextElements::Markdown.new(subtitle) unless subtitle.nil?
        @body = TextElements::Markdown.new(body) unless body.nil?
        @subtext = TextElements::Markdown.new(subtext) unless subtext.nil?
        @slack_icon = CompositionObjects::SlackIcon.new(slack_icon) unless slack_icon.nil?
        super(**kwargs)
        SlackBuilder::Evaluator.call(self, &blk) if blk
      end

      def to_h
        super.tap do |h|
          h[:hero_image] = @hero_image.to_h if defined?(@hero_image)
          h[:icon] = @icon.to_h if defined?(@icon)
          h[:slack_icon] = @slack_icon.to_h if defined?(@slack_icon)
          h[:title] = @title.to_h if defined?(@title)
          h[:subtitle] = @subtitle.to_h if defined?(@subtitle)
          h[:body] = @body.to_h if defined?(@body)
          h[:subtext] = @subtext.to_h if defined?(@subtext)
          h[:actions] = @actions.to_a if defined?(@actions)
        end
      end

      def hero_image(...)
        raise ArgumentError, 'Card hero_image is already set' if defined?(@hero_image)

        @hero_image = Image.new(...)
      end

      def icon(...)
        raise ArgumentError, 'Card icon is already set' if defined?(@icon)

        @icon = Image.new(...)
      end

      def title(...)
        return unless block_given?
        raise ArgumentError, 'Card title is already set' if defined?(@title)

        @title = Title.build(...)
      end

      def subtitle(...)
        return unless block_given?
        raise ArgumentError, 'Card subtitle is already set' if defined?(@subtitle)

        @subtitle = Subtitle.build(...)
      end

      def body(...)
        return unless block_given?
        raise ArgumentError, 'Card body is already set' if defined?(@body)

        @body = Body.build(...)
      end

      def subtext(...)
        return unless block_given?
        raise ArgumentError, 'Card subtext is already set' if defined?(@subtext)

        @subtext = Subtext.build(...)
      end

      def actions(...)
        return unless block_given?
        raise ArgumentError, 'Card actions are already set' if defined?(@actions)

        @actions = Actions.new(...)
      end
    end
  end
end
