# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::RichText do
  subject { appendable.to_a }

  include_context 'with an appendable'

  let(:blocks) do
    proc do
      rich_text { section { text 'Hello' } }
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'rich_text',
        elements: [
          {
            type: 'rich_text_section',
            elements: [
              {
                type: 'text',
                text: 'Hello',
              },
            ],
          },
        ],
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }

  context 'without a block' do
    let(:blocks) do
      proc do
        rich_text
      end
    end

    it { is_expected.to be_empty }
  end
end
