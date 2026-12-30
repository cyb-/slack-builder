# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::RichText do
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
  end

  describe '.new' do
    context 'when section is called with a block_id' do
      let(:blocks) do
        proc do
          section block_id: 'intro' do
            text 'Hello'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'wrong number of arguments (given 1, expected 0)') }
    end
  end

  include_examples 'appendable element'
  include_examples 'serializable element'
end
