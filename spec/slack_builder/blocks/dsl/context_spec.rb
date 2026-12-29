# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::Context do
  subject { appendable.to_a }

  include_context 'with an appendable'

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

  context 'without a block' do
    let(:blocks) do
      proc do
        context
      end
    end

    it { is_expected.to be_empty }
  end
end
