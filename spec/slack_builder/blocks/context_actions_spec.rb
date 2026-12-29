# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::ContextActions do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      context_actions block_id: 'answer_actions' do
        icon_button 'Delete', icon: :trash
      end
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'context_actions',
        block_id: 'answer_actions',
        elements: [
          {
            type: 'icon_button',
            icon: 'trash',
            text: {
              type: 'plain_text',
              text: 'Delete',
              emoji: true,
            },
          },
        ],
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without arguments or a block' do
    let(:blocks) do
      proc do
        context_actions
      end
    end

    it { is_expected.to be_empty }
  end

  context 'with a block_id and without a block' do
    let(:blocks) do
      proc do
        context_actions block_id: 'answer_actions'
      end
    end

    let(:expected_blocks) do
      [
        {
          type: 'context_actions',
          block_id: 'answer_actions',
          elements: [],
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end
end
