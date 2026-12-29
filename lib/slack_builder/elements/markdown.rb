# frozen_string_literal: true

require_relative '../base/text_element'

module SlackBuilder
  module Elements
    class Markdown < Base::TextElement
      TYPE = 'markdown'
    end
  end
end
