# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::CompositionObjects::Mrkdwn do
  subject(:element) { described_class.new('Foo bar baz') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'mrkdwn',
        text: 'Foo bar baz',
        verbatim: false,
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with verbatim option' do
      let(:element) { described_class.new('Foo bar baz', verbatim: true) }

      let(:expected_attributes) do
        {
          type: 'mrkdwn',
          text: 'Foo bar baz',
          verbatim: true,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with a block_id' do
      let(:element) { described_class.new('Foo bar baz', block_id: 'world') }

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :block_id') }
    end
  end

  include_examples 'serializable element'
end
