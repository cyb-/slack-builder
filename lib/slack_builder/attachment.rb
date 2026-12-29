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
end
