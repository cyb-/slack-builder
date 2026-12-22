# frozen_string_literal: true

require_relative 'text'

module SlackBuilder
  module Elements
    module RichTextElements
      class Link < Text
        TYPE = 'link'

        def initialize(*args, url:, unsafe: false, from_llm: nil, **kwargs)
          @url = url
          @unsafe = unsafe
          @from_llm = from_llm unless from_llm.nil?
          super(*args, **kwargs)
        end

        def to_h
          super.merge(url: @url, unsafe: @unsafe).tap do |h|
            h[:from_llm] = @from_llm if defined?(@from_llm)
          end
        end
      end
    end
  end
end
