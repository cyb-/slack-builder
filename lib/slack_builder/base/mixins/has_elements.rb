# frozen_string_literal: true

require_relative 'appendable'

module SlackBuilder
  module Base
    module Mixins
      module HasElements
        include Appendable

        ELEMENTS_KEY_NAME = :elements

        def to_h
          super.merge(self.class::ELEMENTS_KEY_NAME => serialized_elements)
        end
      end
    end
  end
end
