# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::RichText do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      rich_text { section { text 'Hello' } }
    end
  end

  let(:expected_blocks) do
    [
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
            ],
          },
        ],
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without arguments or a block' do
    let(:blocks) do
      proc do
        rich_text
      end
    end

    it { is_expected.to be_empty }
  end

  context 'with a nil block_id and without a block' do
    let(:blocks) do
      proc do
        rich_text block_id: nil
      end
    end

    it { is_expected.to be_empty }
  end

  context 'with a block_id and without a block' do
    let(:blocks) do
      proc do
        rich_text block_id: 'release_notes'
      end
    end

    let(:expected_blocks) do
      [
        {
          type: 'rich_text',
          block_id: 'release_notes',
          elements: [],
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end
end
