# frozen_string_literal: true

require_relative '../rich_text'

module SlackBuilder
  module Blocks
    module DSL
      module RichText
        def rich_text(...)
          add Blocks::RichText.new(...) if block_given?
        end
      end
    end
  end
end
