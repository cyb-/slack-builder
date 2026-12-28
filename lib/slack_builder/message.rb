# frozen_string_literal: true

require_relative 'attachment'
require_relative 'blocks/actions'
require_relative 'blocks/container'
require_relative 'blocks/context'
require_relative 'blocks/context_actions'
require_relative 'blocks/divider'
require_relative 'blocks/header'
require_relative 'blocks/image'
require_relative 'blocks/markdown'
require_relative 'blocks/plan'
require_relative 'blocks/rich_text'
require_relative 'blocks/section'
require_relative 'blocks/task_card'
require_relative 'blocks/video'
require_relative 'elements/base/concerns/collection'
require_relative 'elements/base/concerns/serializable'

module SlackBuilder
  class Message
    include Elements::Base::Concerns::Collection
    include Elements::Base::Concerns::Serializable
    include Blocks::Actions
    include Blocks::Container
    include Blocks::Context
    include Blocks::ContextActions
    include Blocks::Divider
    include Blocks::Header
    include Blocks::Image
    include Blocks::Markdown
    include Blocks::Plan
    include Blocks::RichText
    include Blocks::Section
    include Blocks::TaskCard
    include Blocks::Video

    def initialize(text = nil, &blk)
      @text = text unless text.nil?
      @attachments = []
      super(&blk)
    end

    def to_h
      {}.tap do |h|
        h[:text] = @text if defined?(@text)
        h[:blocks] = serialized_elements if any?
        h[:attachments] = @attachments.map(&:to_h) if @attachments.any?
      end
    end

    def attachment(*args, **kwargs, &blk)
      return if [*args, *kwargs.values, blk].compact.empty?

      Attachment.new(*args, **kwargs, &blk).tap do |a|
        @attachments << a
      end
    end
  end
end
