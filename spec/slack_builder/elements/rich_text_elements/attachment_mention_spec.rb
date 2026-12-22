# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::RichTextElements::AttachmentMention do
  subject(:element) { described_class.new('https://example.com/tasks/42') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'attachment_mention',
        url: 'https://example.com/tasks/42',
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with all optional fields' do
      let(:element) { described_class.new('https://example.com/tasks/42', text: 'Task #42', app_id: 'A0123ABC', entity_id: 'E0123ABC', icon_url: 'https://example.com/icon.png', channel_id: 'C0123ABC', ts: '1712345678.000100', full_size_preview_enabled: true, icon_name: 'sf-record', reference_object_type: 'record', product_name: 'Tasks') }

      let(:expected_attributes) do
        {
          type: 'attachment_mention',
          url: 'https://example.com/tasks/42',
          text: 'Task #42',
          app_id: 'A0123ABC',
          entity_id: 'E0123ABC',
          icon_url: 'https://example.com/icon.png',
          channel_id: 'C0123ABC',
          ts: '1712345678.000100',
          full_size_preview_enabled: true,
          icon_name: 'sf-record',
          reference_object_type: 'record',
          product_name: 'Tasks',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'when full_size_preview_enabled is false' do
      let(:element) { described_class.new('https://example.com/tasks/42', full_size_preview_enabled: false) }

      let(:expected_attributes) do
        {
          type: 'attachment_mention',
          url: 'https://example.com/tasks/42',
          full_size_preview_enabled: false,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with all styles' do
      let(:element) { described_class.new('https://example.com/tasks/42', bold: true, italic: true, strike: true, underline: true, highlight: true, client_highlight: true, unlink: true) }

      let(:expected_attributes) do
        {
          type: 'attachment_mention',
          url: 'https://example.com/tasks/42',
          style: {
            bold: true,
            italic: true,
            strike: true,
            underline: true,
            highlight: true,
            client_highlight: true,
            unlink: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  include_examples 'serializable element'
end
