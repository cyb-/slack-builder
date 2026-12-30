# frozen_string_literal: true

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
  class Attachment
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

    def initialize(color: nil, &blk)
      @color = color.to_s unless color.nil?
      super(&blk)
    end

    def to_h
      { blocks: serialized_elements }.tap do |h|
        h[:color] = @color if defined?(@color)
      end
    end
  end

  def self.attachment(...)
    Attachment.new(...)
  end
end
