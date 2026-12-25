# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Section do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      section 'Hello'
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'section',
        text: {
          type: 'mrkdwn',
          text: 'Hello',
          verbatim: false,
        },
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without arguments or a block' do
    let(:blocks) do
      proc do
        section
      end
    end

    it { is_expected.to be_empty }
  end

  context 'with expand set to false and without a block' do
    let(:blocks) do
      proc do
        section expand: false
      end
    end

    it { is_expected.to eq([{ type: 'section', expand: false }]) }
  end
end
