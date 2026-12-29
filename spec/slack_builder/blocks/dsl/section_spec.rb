# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::Section do
  subject { appendable.to_a }

  include_context 'with an appendable'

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
