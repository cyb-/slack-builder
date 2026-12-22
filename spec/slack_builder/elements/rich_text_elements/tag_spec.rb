# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::RichTextElements::Tag do
  subject(:element) { described_class.new('Deployed') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'tag',
        text: 'Deployed',
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with a color' do
      let(:element) { described_class.new('Deployed', color: :green) }

      let(:expected_attributes) do
        {
          type: 'tag',
          text: 'Deployed',
          color: 'green',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with some styles' do
      let(:element) { described_class.new('Deployed', bold: true, highlight: true) }

      let(:expected_attributes) do
        {
          type: 'tag',
          text: 'Deployed',
          style: {
            bold: true,
            highlight: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with all styles' do
      let(:element) { described_class.new('Deployed', bold: true, italic: true, strike: true, underline: true, highlight: true, client_highlight: true, unlink: true) }

      let(:expected_attributes) do
        {
          type: 'tag',
          text: 'Deployed',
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
