# frozen_string_literal: true

require_relative '../base/element'
require_relative 'concerns/has_highlight_style'
require_relative 'concerns/has_text_style'

module SlackBuilder
  module Elements
    module RichTextElements
      class AttachmentMention < Base::Element
        include Concerns::HasTextStyle
        include Concerns::HasHighlightStyle

        TYPE = 'attachment_mention'

        def initialize(url, text: nil, app_id: nil, entity_id: nil, icon_url: nil, channel_id: nil, ts: nil, # rubocop:disable Naming/MethodParameterName
                       full_size_preview_enabled: nil, icon_name: nil, reference_object_type: nil, product_name: nil, **kwargs)
          @url = url
          @text = text unless text.nil?
          @app_id = app_id unless app_id.nil?
          @entity_id = entity_id unless entity_id.nil?
          @icon_url = icon_url unless icon_url.nil?
          @channel_id = channel_id unless channel_id.nil?
          @ts = ts unless ts.nil?
          @full_size_preview_enabled = full_size_preview_enabled unless full_size_preview_enabled.nil?
          @icon_name = icon_name unless icon_name.nil?
          @reference_object_type = reference_object_type unless reference_object_type.nil?
          @product_name = product_name unless product_name.nil?
          super(**kwargs)
        end

        def to_h
          super.merge(url: @url).tap do |h|
            h[:text] = @text if defined?(@text)
            h[:app_id] = @app_id if defined?(@app_id)
            h[:entity_id] = @entity_id if defined?(@entity_id)
            h[:icon_url] = @icon_url if defined?(@icon_url)
            h[:channel_id] = @channel_id if defined?(@channel_id)
            h[:ts] = @ts if defined?(@ts)
            h[:full_size_preview_enabled] = @full_size_preview_enabled if defined?(@full_size_preview_enabled)
            h[:icon_name] = @icon_name if defined?(@icon_name)
            h[:reference_object_type] = @reference_object_type if defined?(@reference_object_type)
            h[:product_name] = @product_name if defined?(@product_name)
          end
        end
      end
    end
  end
end
