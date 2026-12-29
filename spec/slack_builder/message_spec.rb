# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Message do
  subject(:message) { described_class.new(&blocks) }

  include_context 'with all blocks'

  it 'is not converted to the array of its blocks' do
    expect(Array(message)).to eq([message])
  end

  describe '#to_h' do
    subject { message.to_h }

    let(:expected_payload) do
      {
        blocks: expected_blocks,
      }
    end

    it { is_expected.to eq(expected_payload) }

    context 'with text' do
      let(:text) { '*Hello* world :wave:' }

      let(:message) { described_class.new(text, &blocks) }

      let(:expected_payload) do
        {
          text: text,
          blocks: expected_blocks,
        }
      end

      it { is_expected.to eq(expected_payload) }
    end

    context 'with attachments' do
      let(:expected_attachments) do
        [
          {
            color: 'warning',
            blocks: [
              {
                type: 'rich_text',
                elements: [
                  {
                    type: 'rich_text_section',
                    elements: [
                      {
                        type: 'text',
                        text: 'Hello',
                      },
                      {
                        type: 'broadcast',
                        range: 'here',
                      },
                      {
                        type: 'emoji',
                        name: 'robot_face',
                      },
                    ],
                  },
                ],
              },
              {
                type: 'image',
                image_url: 'https://media.giphy.com/media/cYNjbM2MvPzM8raKvh/giphy.gif',
                alt_text: 'Who',
              },
            ],
          },
        ]
      end

      let(:expected_payload) do
        {
          attachments: expected_attachments,
          blocks: expected_blocks,
        }
      end

      before do
        message.attachment color: :warning do
          rich_text do
            section do
              text 'Hello'
              broadcast :here
              emoji :robot_face
            end
          end
          image 'https://media.giphy.com/media/cYNjbM2MvPzM8raKvh/giphy.gif', alt_text: 'Who'
        end
      end

      it { is_expected.to eq(expected_payload) }
    end

    context 'when attachment is called without arguments or a block' do
      before do
        message.attachment
      end

      it { is_expected.to eq(expected_payload) }
    end

    context 'when attachment is called with a color and without a block' do
      let(:expected_payload) do
        {
          blocks: expected_blocks,
          attachments: [{ blocks: [], color: 'good' }],
        }
      end

      before do
        message.attachment color: :good
      end

      it { is_expected.to eq(expected_payload) }
    end
  end

  describe '#to_hash' do
    subject { message.to_hash }

    it { is_expected.to eq(message.to_h) }
  end

  describe '#as_json' do
    subject { message.as_json }

    it { is_expected.to eq(message.to_h) }
  end

  describe '#to_json' do
    subject { message.to_json }

    it { is_expected.to eq(message.to_h.to_json) }

    context 'when called by JSON.generate' do
      subject { JSON.generate(message) }

      it { is_expected.to eq(message.to_h.to_json) }
    end
  end
end
