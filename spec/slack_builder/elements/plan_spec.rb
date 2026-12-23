# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::Plan do
  subject(:element) { described_class.new('Investigating the failed deploy', &blocks) }

  let(:blocks) do
    proc do
      task 'search_logs', title: 'Search the logs', status: :complete do
        output do
          section { text 'Timeout on api' }
        end
      end
      task 'rollback', title: 'Roll back api', status: :in_progress
    end
  end

  let(:expected_blocks) do
    [
      {
        task_id: 'search_logs',
        title: 'Search the logs',
        status: 'complete',
        output: {
          type: 'rich_text',
          elements: [
            {
              type: 'rich_text_section',
              elements: [{ type: 'text', text: 'Timeout on api' }],
            },
          ],
        },
      },
      {
        task_id: 'rollback',
        title: 'Roll back api',
        status: 'in_progress',
      },
    ]
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'plan',
        title: 'Investigating the failed deploy',
        tasks: expected_blocks,
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with a block_id' do
      let(:element) { described_class.new('Investigating the failed deploy', block_id: 'plan-1', &blocks) }

      it { is_expected.to eq(expected_attributes.merge(block_id: 'plan-1')) }
    end
  end

  include_examples 'collection element'
  include_examples 'serializable element'
end
