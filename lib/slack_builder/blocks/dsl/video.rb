# frozen_string_literal: true

require_relative '../video'

module SlackBuilder
  module Blocks
    module DSL
      module Video
        def video(...)
          add Blocks::Video.new(...)
        end
      end
    end
  end
end
