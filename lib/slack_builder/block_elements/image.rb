# frozen_string_literal: true

require_relative '../base/element'

module SlackBuilder
  module BlockElements
    class Image < Base::Element
      TYPE = 'image'

      def initialize(image_url, alt_text:)
        @image_url = image_url
        @alt_text = alt_text
        super()
      end

      def to_h
        super.merge(image_url: @image_url, alt_text: @alt_text)
      end
    end
  end
end
