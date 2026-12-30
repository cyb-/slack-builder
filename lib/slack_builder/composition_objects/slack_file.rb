# frozen_string_literal: true

module SlackBuilder
  module CompositionObjects
    class SlackFile
      def initialize(url: nil, id: nil)
        @url = url unless url.nil?
        @id = id unless id.nil?
      end

      def to_h
        {}.tap do |h|
          h[:url] = @url if defined?(@url)
          h[:id] = @id if defined?(@id)
        end
      end
    end
  end
end
