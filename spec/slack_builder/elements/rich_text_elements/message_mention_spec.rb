# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::RichTextElements::MessageMention do
  subject(:element) { described_class.new('C0123ABC', message_ts: '1712345678.000100') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'message_mention',
        channel_id: 'C0123ABC',
        message_ts: '1712345678.000100',
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with all optional fields' do
      let(:element) { described_class.new('C0123ABC', message_ts: '1712345678.000100', author_id: 'U0123ABC', thread_ts: '1712345600.000200', text: 'the release thread', url: 'https://example.slack.com/archives/C0123ABC/p1712345678000100') }

      let(:expected_attributes) do
        {
          type: 'message_mention',
          channel_id: 'C0123ABC',
          message_ts: '1712345678.000100',
          author_id: 'U0123ABC',
          thread_ts: '1712345600.000200',
          text: 'the release thread',
          url: 'https://example.slack.com/archives/C0123ABC/p1712345678000100',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with all styles' do
      let(:element) { described_class.new('C0123ABC', message_ts: '1712345678.000100', bold: true, italic: true, strike: true, underline: true, highlight: true, client_highlight: true, unlink: true) }

      let(:expected_attributes) do
        {
          type: 'message_mention',
          channel_id: 'C0123ABC',
          message_ts: '1712345678.000100',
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
