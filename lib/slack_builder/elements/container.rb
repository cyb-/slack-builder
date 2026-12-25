# frozen_string_literal: true

require_relative '../blocks/actions'
require_relative '../blocks/context'
require_relative '../blocks/divider'
require_relative '../blocks/header'
require_relative '../blocks/image'
require_relative '../blocks/rich_text'
require_relative '../blocks/section'
require_relative '../blocks/video'
require_relative '../error'
require_relative 'base/element'
require_relative 'base/slot'
require_relative 'base/concerns/has_elements'
require_relative 'image'
require_relative 'rich_text'
require_relative 'text_elements/markdown'
require_relative 'text_elements/plain_text'

module SlackBuilder
  module Elements
    class Container < Base::Element
      include Base::Concerns::HasElements
      include Blocks::Actions
      include Blocks::Context
      include Blocks::Divider
      include Blocks::Header
      include Blocks::Image
      include Blocks::RichText
      include Blocks::Section
      include Blocks::Video

      TYPE = 'container'
      ELEMENTS_KEY_NAME = :child_blocks

      class Subtitle < Base::Slot
        LABEL = 'Container subtitle'

        def mrkdwn(...)
          add TextElements::Markdown.new(...)
        end

        def plain_text(...)
          add TextElements::PlainText.new(...)
        end
      end

      def initialize(title = nil, subtitle: nil, width: nil, is_collapsible: nil, default_collapsed: nil,
                     has_header_divider: nil, **kwargs, &blk)
        @title = TextElements::PlainText.new(title) unless title.nil?
        @subtitle = TextElements::Markdown.new(subtitle) unless subtitle.nil?
        @width = width.to_s unless width.nil?
        @is_collapsible = is_collapsible unless is_collapsible.nil?
        @default_collapsed = default_collapsed unless default_collapsed.nil?
        @has_header_divider = has_header_divider unless has_header_divider.nil?
        super(**kwargs, &blk)
      end

      def to_h
        super.tap do |h|
          h[:title] = @title.to_h if defined?(@title)
          h[:rich_text_title] = @rich_text_title.to_h if defined?(@rich_text_title)
          h[:subtitle] = @subtitle.to_h if defined?(@subtitle)
          h[:icon] = @icon.to_h if defined?(@icon)
          h[:width] = @width if defined?(@width)
          h[:is_collapsible] = @is_collapsible if defined?(@is_collapsible)
          h[:default_collapsed] = @default_collapsed if defined?(@default_collapsed)
          h[:has_header_divider] = @has_header_divider if defined?(@has_header_divider)
        end
      end

      def rich_text_title(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?
        raise SlackBuilder::Error, 'Container rich_text_title is already set' if defined?(@rich_text_title)

        @rich_text_title = RichText.new(*args, **kwargs, &blk)
      end

      def subtitle(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?
        raise SlackBuilder::Error, 'Container subtitle is already set' if defined?(@subtitle)
        raise SlackBuilder::Error, 'Container subtitle accepts a string or a block, not both' if blk && ![*args, *kwargs.values].compact.empty?

        @subtitle = blk ? Subtitle.new(&blk) : TextElements::Markdown.new(*args, **kwargs)
      end

      def icon(...)
        raise SlackBuilder::Error, 'Container icon is already set' if defined?(@icon)

        @icon = Image.new(...)
      end
    end
  end
end
