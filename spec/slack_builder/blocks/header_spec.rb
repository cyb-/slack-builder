# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Header do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      header 'Hello'
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: 'Hello',
          emoji: true,
        },
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }
end
