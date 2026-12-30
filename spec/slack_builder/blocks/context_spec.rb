# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Context do
  subject(:element) { described_class.new(&blocks) }

  let(:blocks) do
    proc do
      plain_text 'Hello'
      mrkdwn 'World'
      image 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz'
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'plain_text',
        text: 'Hello',
        emoji: true,
      },
      {
        type: 'mrkdwn',
        text: 'World',
        verbatim: false,
      },
      {
        type: 'image',
        image_url: 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif',
        alt_text: 'Foo bar baz',
      },
    ]
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'context',
        elements: expected_blocks,
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with a slack_file_id on the image' do
      let(:blocks) do
        proc do
          image alt_text: 'Oslo, the office dog' do
            slack_file_id 'F0123456789'
          end
        end
      end

      let(:expected_blocks) do
        [
          {
            type: 'image',
            slack_file: {
              id: 'F0123456789',
            },
            alt_text: 'Oslo, the office dog',
          },
        ]
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with a title on the image' do
      let(:blocks) do
        proc do
          image 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', title: 'Hello'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :title') }
    end
  end

  include_examples 'appendable element'
  include_examples 'serializable element'
end
