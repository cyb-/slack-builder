# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::Actions do
  subject { appendable.to_a }

  include_context 'with an appendable'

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

  context 'without a block' do
    let(:blocks) do
      proc do
        actions
      end
    end

    it { is_expected.to be_empty }
  end
end
