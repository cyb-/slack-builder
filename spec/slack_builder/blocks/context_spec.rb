# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Context do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      # rubocop:disable RSpec/EmptyExampleGroup, RSpec/MissingExampleGroupArgument
      context do
        mrkdwn 'Hello'
      end
      # rubocop:enable RSpec/EmptyExampleGroup, RSpec/MissingExampleGroupArgument
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'context',
        elements: [
          {
            type: 'mrkdwn',
            text: 'Hello',
            verbatim: false,
          },
        ],
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without arguments or a block' do
    let(:blocks) do
      proc do
        context
      end
    end

    it { is_expected.to be_empty }
  end

  context 'with a block_id and without a block' do
    let(:blocks) do
      proc do
        context block_id: 'deploy_context'
      end
    end

    let(:expected_blocks) do
      [
        {
          type: 'context',
          block_id: 'deploy_context',
          elements: [],
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end
end
