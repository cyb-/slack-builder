# frozen_string_literal: true

require_relative '../base/element'
require_relative 'mixins/has_highlight_style'
require_relative 'mixins/has_text_style'

module SlackBuilder
  module RichTextElements
    class User < Base::Element
      include Mixins::HasTextStyle
      include Mixins::HasHighlightStyle

      TYPE = 'user'

      def initialize(user_id, from_llm: nil, **kwargs)
        @user_id = user_id
        @from_llm = from_llm unless from_llm.nil?
        super(**kwargs)
      end

      def to_h
        super.merge(user_id: @user_id).tap do |h|
          h[:from_llm] = @from_llm if defined?(@from_llm)
        end
      end
    end
  end
end
