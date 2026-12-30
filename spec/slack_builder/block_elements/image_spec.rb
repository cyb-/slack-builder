# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::BlockElements::Image do
  subject(:element) { described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'image',
        image_url: 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif',
        alt_text: 'Foo bar baz',
      }
    end

    it { is_expected.to eq(expected_attributes) }
  end

  describe '.new' do
    context 'with a title' do
      let(:element) { described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', title: 'Hello') }

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :title') }
    end

    context 'with a block_id' do
      let(:element) { described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', block_id: 'world') }

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :block_id') }
    end
  end

  include_examples 'serializable element'
end
