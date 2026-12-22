# frozen_string_literal: true

require_relative '../base/element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class Channel < Base::Element
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'channel'

        def initialize(channel_id, tab_id: nil, from_llm: nil, **kwargs)
          @channel_id = channel_id
          @tab_id = tab_id unless tab_id.nil?
          @from_llm = from_llm unless from_llm.nil?
          super(**kwargs)
        end

        def to_h
          super.merge(channel_id: @channel_id).tap do |h|
            h[:tab_id] = @tab_id if defined?(@tab_id)
            h[:from_llm] = @from_llm if defined?(@from_llm)
          end
        end
      end
    end
  end
end
