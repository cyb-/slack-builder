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
end
