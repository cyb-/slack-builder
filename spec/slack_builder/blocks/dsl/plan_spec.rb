# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::Plan do
  subject { appendable.to_a }

  include_context 'with an appendable'

  let(:blocks) do
    proc do
      plan 'Investigating the failed deploy' do
        task 'rollback', title: 'Roll back api', status: :in_progress
      end
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'plan',
        title: 'Investigating the failed deploy',
        tasks: [
          {
            task_id: 'rollback',
            title: 'Roll back api',
            status: 'in_progress',
          },
        ],
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without a block' do
    let(:blocks) do
      proc do
        plan 'Investigating the failed deploy'
      end
    end

    it { is_expected.to be_empty }
  end
end
