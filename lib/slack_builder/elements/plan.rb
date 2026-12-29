# frozen_string_literal: true

require_relative '../base/element'
require_relative '../base/mixins/has_elements'
require_relative 'task_card'

module SlackBuilder
  module Elements
    class Plan < Base::Element
      include Base::Concerns::HasElements

      TYPE = 'plan'
      ELEMENTS_KEY_NAME = :tasks

      class Task < TaskCard
        LABEL = 'Plan task'

        def to_h
          super.except(:type)
        end
      end

      def initialize(title, ...)
        @title = title
        super(...)
      end

      def to_h
        super.merge(title: @title)
      end

      def task(...)
        add Task.new(...)
      end
    end
  end
end
