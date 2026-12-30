# frozen_string_literal: true

require_relative 'attachment'
require_relative 'base/mixins/appendable'
require_relative 'base/mixins/serializable'
require_relative 'blocks/dsl/actions'
require_relative 'blocks/dsl/container'
require_relative 'blocks/dsl/context'
require_relative 'blocks/dsl/context_actions'
require_relative 'blocks/dsl/divider'
require_relative 'blocks/dsl/header'
require_relative 'blocks/dsl/image'
require_relative 'blocks/dsl/markdown'
require_relative 'blocks/dsl/plan'
require_relative 'blocks/dsl/rich_text'
require_relative 'blocks/dsl/section'
require_relative 'blocks/dsl/task_card'
require_relative 'blocks/dsl/video'

module SlackBuilder
  class Message
    include Base::Mixins::Appendable
    include Base::Mixins::Serializable
    include Blocks::DSL::Actions
    include Blocks::DSL::Container
    include Blocks::DSL::Context
    include Blocks::DSL::ContextActions
    include Blocks::DSL::Divider
    include Blocks::DSL::Header
    include Blocks::DSL::Image
    include Blocks::DSL::Markdown
    include Blocks::DSL::Plan
    include Blocks::DSL::RichText
    include Blocks::DSL::Section
    include Blocks::DSL::TaskCard
    include Blocks::DSL::Video

    def initialize(text = nil, &blk)
      @text = text unless text.nil?
      @attachments = []
      super(&blk)
    end

    def to_h
      {}.tap do |h|
        h[:text] = @text if @text
        h[:blocks] = serialized_elements if any?
        h[:attachments] = @attachments.map(&:to_h) if @attachments.any?
      end
    end

    def attachment(...)
      return unless block_given?

      Attachment.new(...).tap do |a|
        @attachments << a
      end
    end
  end

  def self.message(...)
    Message.new(...)
  end
end
