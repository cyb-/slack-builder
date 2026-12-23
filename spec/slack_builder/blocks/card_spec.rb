# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Card do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      card title: 'Hello'
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'card',
        title: { type: 'mrkdwn', text: 'Hello', verbatim: false },
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'with a block' do
    let(:blocks) do
      proc do
        card do
          actions { button 'Open', action_id: 'open' }
        end
      end
    end

    let(:expected_blocks) do
      [
        {
          type: 'card',
          actions: [
            { type: 'button', text: { type: 'plain_text', text: 'Open', emoji: true }, action_id: 'open' },
          ],
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end
end
