# frozen_string_literal: true

require_relative '../dsl'
require_relative '../evaluator'
require_relative '../base/block'
require_relative '../composition_objects/plain_text'
require_relative '../composition_objects/slack_file'

module SlackBuilder
  module Blocks
    class Image < Base::Block
      include SlackBuilder::DSL

      TYPE = 'image'

      def initialize(image_url = nil, alt_text:, title: nil, **kwargs, &blk)
        @image_url = image_url unless image_url.nil?
        @alt_text = alt_text
        @title = CompositionObjects::PlainText.new(title) unless title.nil?
        super(**kwargs)
        SlackBuilder::Evaluator.call(self, &blk) if blk
      end

      def to_h
        super.tap do |h|
          h[:image_url] = @image_url if defined?(@image_url)
          h[:slack_file] = @slack_file.to_h if defined?(@slack_file)
          h[:alt_text] = @alt_text
          h[:title] = @title.to_h if defined?(@title)
        end
      end

      def image_url(url)
        return if url.nil?
        raise ArgumentError, 'Image image_url is already set' if defined?(@image_url)

        @image_url = url
      end

      def slack_file_url(url)
        return if url.nil?
        raise ArgumentError, 'Image slack_file is already set' if defined?(@slack_file)

        @slack_file = CompositionObjects::SlackFile.new(url: url)
      end

      def slack_file_id(id)
        return if id.nil?
        raise ArgumentError, 'Image slack_file is already set' if defined?(@slack_file)

        @slack_file = CompositionObjects::SlackFile.new(id: id)
      end

      def title(*args, **kwargs)
        return if [*args, *kwargs].none?
        raise ArgumentError, 'Image title is already set' if defined?(@title)

        @title = CompositionObjects::PlainText.new(*args, **kwargs)
      end
    end
  end
end
