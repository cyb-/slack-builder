# frozen_string_literal: true

require_relative '../../elements/image'

module SlackBuilder
  module Blocks
    module DSL
      module Image
        def image(...)
          add Elements::Image.new(...)
        end
      end
    end
  end
end
