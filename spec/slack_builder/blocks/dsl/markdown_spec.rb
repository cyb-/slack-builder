# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::Markdown do
  subject { appendable.to_a }

  include_context 'with an appendable'

  let(:blocks) do
    proc do
      markdown '**Hello** world'
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'markdown',
        text: '**Hello** world',
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'with a block_id' do
    let(:blocks) do
      proc do
        markdown '**Hello** world', block_id: 'summary'
      end
    end

    let(:expected_blocks) do
      [
        {
          type: 'markdown',
          block_id: 'summary',
          text: '**Hello** world',
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end
end
