# frozen_string_literal: true

require_relative '../dsl'
require_relative '../error'
require_relative '../evaluator'
require_relative 'base/element'
require_relative 'base/concerns/collection'
require_relative 'composition_objects/slack_icon'
require_relative 'rich_text'
require_relative 'url_source'

module SlackBuilder
  module Elements
    class TaskCard < Base::Element
      include SlackBuilder::DSL

      TYPE = 'task_card'
      LABEL = 'Task card'

      class Sources
        include Base::Concerns::Collection

        def to_a
          serialized_elements
        end

        def url(...)
          add UrlSource.new(...)
        end
      end

      def initialize(task_id, title:, status:, icon: nil, hide_title: nil, **kwargs, &blk)
        @task_id = task_id
        @title = title
        @status = status.to_s
        @icon = CompositionObjects::SlackIcon.new(icon) unless icon.nil?
        @hide_title = hide_title unless hide_title.nil?
        super(**kwargs)
        SlackBuilder::Evaluator.call(self, &blk) if blk
      end

      def to_h
        super.merge(task_id: @task_id, title: @title, status: @status).tap do |h|
          h[:details] = @details.to_h if defined?(@details)
          h[:output] = @output.to_h if defined?(@output)
          h[:sources] = @sources.to_a if defined?(@sources)
          h[:icon] = @icon.to_h if defined?(@icon)
          h[:hide_title] = @hide_title if defined?(@hide_title)
        end
      end

      def details(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?
        raise SlackBuilder::Error, "#{self.class::LABEL} details are already set" if defined?(@details)

        @details = RichText.new(*args, **kwargs, &blk)
      end

      def output(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?
        raise SlackBuilder::Error, "#{self.class::LABEL} output is already set" if defined?(@output)

        @output = RichText.new(*args, **kwargs, &blk)
      end

      def sources(*args, **kwargs, &blk)
        return if [*args, *kwargs.values, blk].compact.empty?
        raise SlackBuilder::Error, "#{self.class::LABEL} sources are already set" if defined?(@sources)

        @sources = Sources.new(*args, **kwargs, &blk)
      end
    end
  end
end
