# frozen_string_literal: true

require_relative '../base/element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class MessageMention < Base::Element
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'message_mention'

        def initialize(channel_id, message_ts:, author_id: nil, thread_ts: nil, text: nil, url: nil, **kwargs)
          @channel_id = channel_id
          @message_ts = message_ts
          @author_id = author_id unless author_id.nil?
          @thread_ts = thread_ts unless thread_ts.nil?
          @text = text unless text.nil?
          @url = url unless url.nil?
          super(**kwargs)
        end

        def to_h
          super.merge(channel_id: @channel_id, message_ts: @message_ts).tap do |h|
            h[:author_id] = @author_id if defined?(@author_id)
            h[:thread_ts] = @thread_ts if defined?(@thread_ts)
            h[:text] = @text if defined?(@text)
            h[:url] = @url if defined?(@url)
          end
        end
      end
    end
  end
end
