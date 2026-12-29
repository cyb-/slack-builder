# frozen_string_literal: true

require_relative '../blocks/dsl/actions'
require_relative '../blocks/dsl/context'
require_relative '../blocks/dsl/divider'
require_relative '../blocks/dsl/header'
require_relative '../blocks/dsl/image'
require_relative '../blocks/dsl/rich_text'
require_relative '../blocks/dsl/section'
require_relative '../blocks/dsl/video'
require_relative '../base/element'
require_relative '../base/slot'
require_relative '../base/mixins/has_elements'
require_relative 'image'
require_relative 'rich_text'
require_relative '../composition_objects/mrkdwn'
require_relative '../composition_objects/plain_text'

module SlackBuilder
  module Elements
    class Container < Base::Element
      include Base::Mixins::HasElements
      include Blocks::DSL::Actions
      include Blocks::DSL::Context
      include Blocks::DSL::Divider
      include Blocks::DSL::Header
      include Blocks::DSL::Image
      include Blocks::DSL::RichText
      include Blocks::DSL::Section
      include Blocks::DSL::Video

      TYPE = 'container'
      ELEMENTS_KEY_NAME = :child_blocks

      class Subtitle < Base::Slot
        LABEL = 'Container subtitle'

        def mrkdwn(...)
          add CompositionObjects::Mrkdwn.new(...)
        end

        def plain_text(...)
          add CompositionObjects::PlainText.new(...)
        end
      end

      def initialize(title = nil, subtitle: nil, width: nil, is_collapsible: nil, default_collapsed: nil,
                     has_header_divider: nil, **kwargs, &blk)
        @title = CompositionObjects::PlainText.new(title) unless title.nil?
        @subtitle = CompositionObjects::Mrkdwn.new(subtitle) unless subtitle.nil?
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

      def rich_text_title(...)
        return unless block_given?
        raise ArgumentError, 'Container rich_text_title is already set' if defined?(@rich_text_title)

        @rich_text_title = RichText.new(...)
      end

      def subtitle(*args, **kwargs, &blk)
        return if [*args, *kwargs, blk].none?
        raise ArgumentError, 'Container subtitle is already set' if defined?(@subtitle)
        raise ArgumentError, 'Container subtitle accepts a string or a block, not both' if blk && (args.any? || kwargs.any?)

        @subtitle = blk ? Subtitle.build(&blk) : CompositionObjects::Mrkdwn.new(*args, **kwargs)
      end

      def icon(...)
        raise ArgumentError, 'Container icon is already set' if defined?(@icon)

        @icon = Image.new(...)
      end
    end
  end
end
