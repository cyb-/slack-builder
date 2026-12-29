# frozen_string_literal: true

require_relative '../base/element'

module SlackBuilder
  module BlockElements
    class UrlSource < Base::Element
      TYPE = 'url'

      def initialize(url, text:)
        @url = url
        @text = text
        super()
      end

      def to_h
        super.merge(url: @url, text: @text)
      end
    end
  end
end
