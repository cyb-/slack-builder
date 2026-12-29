# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Actions do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      actions { button 'Open', url: 'https://example.com' }
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'actions',
        elements: [
          {
            type: 'button',
            text: {
              type: 'plain_text',
              text: 'Open',
              emoji: true,
            },
            url: 'https://example.com',
          },
        ],
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without arguments or a block' do
    let(:blocks) do
      proc do
        actions
      end
    end

    it { is_expected.to be_empty }
  end

  context 'with a block_id and without a block' do
    let(:blocks) do
      proc do
        actions block_id: 'deploy_actions'
      end
    end

    let(:expected_blocks) do
      [
        {
          type: 'actions',
          block_id: 'deploy_actions',
          elements: [],
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end
end
