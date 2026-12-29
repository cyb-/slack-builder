# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::TaskCard do
  subject { appendable.to_a }

  include_context 'with an appendable'

  let(:blocks) do
    proc do
      task_card 'search_logs', title: 'Search the deploy logs', status: :complete do
        output { section { text 'No errors found' } }
      end
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'task_card',
        task_id: 'search_logs',
        title: 'Search the deploy logs',
        status: 'complete',
        output: {
          type: 'rich_text',
          elements: [
            {
              type: 'rich_text_section',
              elements: [{ type: 'text', text: 'No errors found' }],
            },
          ],
        },
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without a block' do
    let(:blocks) do
      proc do
        task_card 'search_logs', title: 'Search the deploy logs', status: :in_progress
      end
    end

    let(:expected_blocks) do
      [
        {
          type: 'task_card',
          task_id: 'search_logs',
          title: 'Search the deploy logs',
          status: 'in_progress',
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end
end
