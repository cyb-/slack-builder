# frozen_string_literal: true

require_relative '../base/element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class Team < Base::Element
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'team'

        def initialize(team_id, **kwargs)
          @team_id = team_id
          super(**kwargs)
        end

        def to_h
          super.merge(team_id: @team_id)
        end
      end
    end
  end
end
