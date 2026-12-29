# frozen_string_literal: true

require_relative '../../elements/video'

module SlackBuilder
  module Blocks
    module DSL
      module Video
        def video(...)
          add Elements::Video.new(...)
        end
      end
    end
  end
end
