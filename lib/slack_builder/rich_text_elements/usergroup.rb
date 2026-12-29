# frozen_string_literal: true

require_relative '../base/element'
require_relative 'mixins/has_highlight_style'
require_relative 'mixins/has_text_style'

module SlackBuilder
  module RichTextElements
    class Usergroup < Base::Element
      include Mixins::HasTextStyle
      include Mixins::HasHighlightStyle

      TYPE = 'usergroup'

      def initialize(usergroup_id, ...)
        @usergroup_id = usergroup_id
        super(...)
      end

      def to_h
        super.merge(usergroup_id: @usergroup_id)
      end
    end
  end
end
