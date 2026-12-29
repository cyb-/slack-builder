# frozen_string_literal: true

require_relative 'base/element'
require_relative 'base/concerns/has_elements'
require_relative 'rich_text_elements/attachment_mention'
require_relative 'rich_text_elements/broadcast'
require_relative 'rich_text_elements/channel'
require_relative 'rich_text_elements/color'
require_relative 'rich_text_elements/date'
require_relative 'rich_text_elements/emoji'
require_relative 'rich_text_elements/link'
require_relative 'rich_text_elements/message_mention'
require_relative 'rich_text_elements/tag'
require_relative 'rich_text_elements/team'
require_relative 'rich_text_elements/text'
require_relative 'rich_text_elements/user'
require_relative 'rich_text_elements/usergroup'

module SlackBuilder
  module Elements
    class RichText < Base::Element
      include Base::Concerns::HasElements

      TYPE = 'rich_text'

      module HasBorder
        def initialize(border: nil, **kwargs, &blk)
          @border = border unless border.nil?
          super(**kwargs, &blk)
        end

        def to_h
          super.tap do |h|
            h[:border] = @border if defined?(@border)
          end
        end
      end

      class Section < Base::Element
        include Base::Concerns::HasElements

        TYPE = 'rich_text_section'

        def attachment_mention(...)
          add RichTextElements::AttachmentMention.new(...)
        end

        def broadcast(...)
          add RichTextElements::Broadcast.new(...)
        end

        def channel(...)
          add RichTextElements::Channel.new(...)
        end

        def color(...)
          add RichTextElements::Color.new(...)
        end

        def date(...)
          add RichTextElements::Date.new(...)
        end

        def emoji(...)
          add RichTextElements::Emoji.new(...)
        end

        def link(...)
          add RichTextElements::Link.new(...)
        end

        def message_mention(...)
          add RichTextElements::MessageMention.new(...)
        end

        def tag(...)
          add RichTextElements::Tag.new(...)
        end

        def team(...)
          add RichTextElements::Team.new(...)
        end

        def text(...)
          add RichTextElements::Text.new(...)
        end

        def user(...)
          add RichTextElements::User.new(...)
        end

        def usergroup(...)
          add RichTextElements::Usergroup.new(...)
        end
      end

      class Preformatted < Section
        include HasBorder

        TYPE = 'rich_text_preformatted'

        def initialize(language: nil, **kwargs, &blk)
          @language = language.to_s unless language.nil?
          super(**kwargs, &blk)
        end

        def to_h
          super.tap do |h|
            h[:language] = @language if defined?(@language)
          end
        end
      end

      class Quote < Section
        include HasBorder

        TYPE = 'rich_text_quote'
      end

      class List < Base::Element
        include Base::Concerns::HasElements
        include HasBorder

        TYPE = 'rich_text_list'

        def initialize(style, indent: nil, offset: nil, **kwargs, &blk)
          @style = style&.to_s
          @indent = indent unless indent.nil?
          @offset = offset unless offset.nil?
          super(**kwargs, &blk)
        end

        def to_h
          super.merge(style: @style).tap do |h|
            h[:indent] = @indent if defined?(@indent)
            h[:offset] = @offset if defined?(@offset)
          end
        end

        def section(*args, **kwargs, &blk)
          return if [*args, *kwargs.values, blk].compact.empty?

          add Section.new(*args, **kwargs, &blk)
        end
      end

      def section(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add Section.new(*args, **kwargs, &blk)
      end

      def preformatted(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add Preformatted.new(*args, **kwargs, &blk)
      end

      def quote(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?

        add Quote.new(*args, **kwargs, &blk)
      end

      def list(*args, **kwargs, &blk)
        element = List.new(*args, **kwargs, &blk)
        add element unless [*args, *kwargs.values, blk].compact.empty?
      end
    end
  end
end
