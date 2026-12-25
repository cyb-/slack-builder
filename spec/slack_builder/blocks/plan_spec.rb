# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Plan do
  subject { collection.to_a }

  include_context 'with block collection'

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

  context 'without arguments or a block' do
    let(:blocks) do
      proc do
        plan
      end
    end

    it { expect { collection }.to raise_error(ArgumentError, 'wrong number of arguments (given 0, expected 1+)') }
  end

  context 'with a title and without a block' do
    let(:blocks) do
      proc do
        plan 'Investigating the failed deploy'
      end
    end

    let(:expected_blocks) do
      [
        {
          type: 'plan',
          title: 'Investigating the failed deploy',
          tasks: [],
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end

  context 'with a nil title and without a block' do
    let(:blocks) do
      proc do
        plan nil
      end
    end

    it { is_expected.to be_empty }
  end

  context 'with a nil title and an unknown keyword' do
    let(:blocks) do
      proc do
        plan nil, blok_id: nil
      end
    end

    it { expect { collection }.to raise_error(ArgumentError, 'unknown keyword: :blok_id') }
  end
end
