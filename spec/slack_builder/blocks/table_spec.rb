# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Table do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      table block_id: 'repositories' do
        column 'Repository'
        row { raw_text 'slack_builder' }
      end
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'table',
        block_id: 'repositories',
        rows: [
          [{ type: 'raw_text', text: 'Repository' }],
          [{ type: 'raw_text', text: 'slack_builder' }],
        ],
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without a block' do
    let(:blocks) do
      proc do
        table
      end
    end

    it { is_expected.to be_empty }
  end
end
