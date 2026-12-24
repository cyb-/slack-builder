# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::Header do
  subject(:element) { described_class.new('Hello world') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: 'Hello world',
          emoji: true,
        },
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with level option' do
      let(:element) { described_class.new('Hello world', level: 2) }

      let(:expected_attributes) do
        {
          type: 'header',
          text: {
            type: 'plain_text',
            text: 'Hello world',
            emoji: true,
          },
          level: 2,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  include_examples 'serializable element'
end
