# frozen_string_literal: true

require_relative '../base/element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class User < Base::Element
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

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
end
