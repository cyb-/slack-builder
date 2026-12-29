# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::Container do
  subject { appendable.to_a }

  include_context 'with an appendable'

  let(:blocks) do
    proc do
      container 'Deploy #42' do
        divider
      end
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'container',
        title: {
          type: 'plain_text',
          text: 'Deploy #42',
          emoji: true,
        },
        child_blocks: [
          { type: 'divider' },
        ],
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without a block' do
    let(:blocks) do
      proc do
        container 'Deploy #42'
      end
    end

    it { is_expected.to be_empty }
  end
end
