# frozen_string_literal: true

require_relative '../../elements/rich_text'

module SlackBuilder
  module Blocks
    module DSL
      module RichText
        def rich_text(...)
          add Elements::RichText.new(...) if block_given?
        end
      end
    end
  end
end
