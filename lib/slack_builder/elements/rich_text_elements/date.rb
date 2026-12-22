# frozen_string_literal: true

require_relative '../base/element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class Date < Base::Element
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'date'

        def initialize(timestamp, format:, timezone: nil, url: nil, fallback: nil, code: false, **kwargs)
          @timestamp = timestamp
          @format = format
          @timezone = timezone unless timezone.nil?
          @url = url unless url.nil?
          @fallback = fallback unless fallback.nil?
          super(**kwargs)
          style.merge!(code: code)
        end

        def to_h
          super.merge(timestamp: @timestamp, format: @format).tap do |h|
            h[:timezone] = @timezone if defined?(@timezone)
            h[:url] = @url if defined?(@url)
            h[:fallback] = @fallback if defined?(@fallback)
          end
        end
      end
    end
  end
end
