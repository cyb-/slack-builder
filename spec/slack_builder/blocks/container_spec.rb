# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Container do
  subject { collection.to_a }

  include_context 'with block collection'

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

  context 'without arguments or a block' do
    let(:blocks) do
      proc do
        container
      end
    end

    it { is_expected.to be_empty }
  end

  context 'with a title and without a block' do
    let(:blocks) do
      proc do
        container 'Deploy #42'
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
          child_blocks: [],
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end
end
