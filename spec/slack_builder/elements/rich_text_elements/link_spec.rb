# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::RichTextElements::Link do
  subject(:element) { described_class.new('Hello', url: 'https://example.com') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'link',
        text: 'Hello',
        url: 'https://example.com',
        unsafe: false,
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with unsafe option' do
      let(:element) { described_class.new('Hello', url: 'https://example.com', unsafe: true) }

      let(:expected_attributes) do
        {
          type: 'link',
          text: 'Hello',
          url: 'https://example.com',
          unsafe: true,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with from_llm option' do
      let(:element) { described_class.new('Hello', url: 'https://example.com', from_llm: true) }

      let(:expected_attributes) do
        {
          type: 'link',
          text: 'Hello',
          url: 'https://example.com',
          unsafe: false,
          from_llm: true,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with is_slack_url option' do
      let(:element) { described_class.new('Hello', url: 'https://example.com', is_slack_url: true) }

      let(:expected_attributes) do
        {
          type: 'link',
          text: 'Hello',
          url: 'https://example.com',
          unsafe: false,
          is_slack_url: true,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with truncated option' do
      let(:element) { described_class.new('Hello', url: 'https://example.com', truncated: true) }

      let(:expected_attributes) do
        {
          type: 'link',
          text: 'Hello',
          url: 'https://example.com',
          unsafe: false,
          truncated: true,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with some styles' do
      let(:element) { described_class.new('Hello', url: 'https://example.com', bold: true, code: true) }

      let(:expected_attributes) do
        {
          type: 'link',
          text: 'Hello',
          url: 'https://example.com',
          unsafe: false,
          style: {
            bold: true,
            code: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with all styles' do
      let(:element) { described_class.new('Hello', url: 'https://example.com', bold: true, italic: true, strike: true, underline: true, highlight: true, client_highlight: true, unlink: true, code: true) }

      let(:expected_attributes) do
        {
          type: 'link',
          text: 'Hello',
          url: 'https://example.com',
          unsafe: false,
          style: {
            bold: true,
            italic: true,
            strike: true,
            underline: true,
            highlight: true,
            client_highlight: true,
            unlink: true,
            code: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  include_examples 'serializable element'
end
