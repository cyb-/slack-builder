# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::RichText do
  subject(:element) { described_class.new(&blocks) }

  include_context 'with rich_text blocks'

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_payload) do
      {
        type: 'rich_text',
        elements: expected_blocks,
      }
    end

    it { is_expected.to eq(expected_payload) }

    context 'when section, preformatted and quote are called without arguments or a block' do
      let(:blocks) do
        proc do
          section
          preformatted
          quote
        end
      end

      it { is_expected.to eq(type: 'rich_text', elements: []) }
    end

    context 'when list is called with a nil style and without a block' do
      let(:blocks) do
        proc do
          list nil
        end
      end

      it { is_expected.to eq(type: 'rich_text', elements: []) }
    end

    context 'when preformatted, quote and list are called with arguments and without a block' do
      let(:blocks) do
        proc do
          preformatted language: :ruby
          quote border: 1
          list :bullet
        end
      end

      let(:expected_payload) do
        {
          type: 'rich_text',
          elements: [
            { type: 'rich_text_preformatted', language: 'ruby', elements: [] },
            { type: 'rich_text_quote', border: 1, elements: [] },
            { type: 'rich_text_list', style: 'bullet', elements: [] },
          ],
        }
      end

      it { is_expected.to eq(expected_payload) }
    end
  end

  describe '.new' do
    context 'when list is called without arguments or a block' do
      let(:blocks) do
        proc do
          list
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'wrong number of arguments (given 0, expected 1)') }
    end

    context 'when list is called with a nil style and an unknown keyword' do
      let(:blocks) do
        proc do
          list nil, ident: nil
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :ident') }
    end

    context 'when section is called with a string' do
      let(:blocks) do
        proc do
          section 'Hello'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'wrong number of arguments (given 1, expected 0)') }
    end
  end

  include_examples 'collection element'
  include_examples 'serializable element'
end
