# frozen_string_literal: true

require_relative '../base/element'

module SlackBuilder
  module CompositionObjects
    class Mrkdwn < Base::Element
      TYPE = 'mrkdwn'

      def initialize(text, verbatim: false, **kwargs)
        @text = text
        @verbatim = verbatim
        super(**kwargs)
      end

      def to_h
        super.merge(text: @text, verbatim: @verbatim)
      end
    end
  end
end
