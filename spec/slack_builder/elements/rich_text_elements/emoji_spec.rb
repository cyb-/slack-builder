# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::RichTextElements::Emoji do
  subject(:element) { described_class.new(:wave) }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'emoji',
        name: 'wave',
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with unicode option' do
      let(:element) { described_class.new(:wave, unicode: '1f44b') }

      let(:expected_attributes) do
        {
          type: 'emoji',
          name: 'wave',
          unicode: '1f44b',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with some styles' do
      let(:element) { described_class.new(:wave, bold: true, highlight: true) }

      let(:expected_attributes) do
        {
          type: 'emoji',
          name: 'wave',
          style: {
            bold: true,
            highlight: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with all styles' do
      let(:element) { described_class.new(:wave, bold: true, italic: true, strike: true, underline: true, highlight: true, client_highlight: true, unlink: true) }

      let(:expected_attributes) do
        {
          type: 'emoji',
          name: 'wave',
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
