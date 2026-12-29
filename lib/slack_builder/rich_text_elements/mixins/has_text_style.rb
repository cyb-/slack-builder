# frozen_string_literal: true

require_relative 'has_style'

module SlackBuilder
  module Elements
    module RichTextElements
      module Concerns
        module HasTextStyle
          include HasStyle

          def initialize(*args, bold: false, italic: false, strike: false, underline: false, **kwargs)
            super(*args, **kwargs)
            style.merge!(bold: bold, italic: italic, strike: strike, underline: underline)
          end
        end
      end
    end
  end
end
