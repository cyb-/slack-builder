# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::RichText::Preformatted do
  subject(:element) { described_class.new(&blocks) }

  let(:blocks) do
    proc do
      text 'Hello', bold: true, code: true
      link 'world', url: 'https://example.com'
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'text',
        text: 'Hello',
        style: {
          bold: true,
          code: true,
        },
      },
      {
        type: 'link',
        text: 'world',
        url: 'https://example.com',
        unsafe: false,
      },
    ]
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_payload) do
      {
        type: 'rich_text_preformatted',
        elements: expected_blocks,
      }
    end

    it { is_expected.to eq(expected_payload) }

    context 'with border option' do
      let(:element) { described_class.new(border: 1, &blocks) }

      let(:expected_payload) do
        {
          type: 'rich_text_preformatted',
          elements: expected_blocks,
          border: 1,
        }
      end

      it { is_expected.to eq(expected_payload) }
    end

    context 'with language option' do
      let(:element) { described_class.new(language: :ruby, &blocks) }

      let(:expected_payload) do
        {
          type: 'rich_text_preformatted',
          elements: expected_blocks,
          language: 'ruby',
        }
      end

      it { is_expected.to eq(expected_payload) }
    end
  end

  describe '.new' do
    context 'with a rich text element other than text and link' do
      let(:blocks) do
        proc do
          user 'SLACK_USER_ID'
        end
      end

      it { expect { element }.to raise_error(NoMethodError, /user/) }
    end
  end

  include_examples 'collection element'
  include_examples 'serializable element'
end
