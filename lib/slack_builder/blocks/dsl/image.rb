# frozen_string_literal: true

require_relative '../image'

module SlackBuilder
  module Blocks
    module DSL
      module Image
        def image(...)
          add Blocks::Image.new(...)
        end
      end
    end
  end
end
