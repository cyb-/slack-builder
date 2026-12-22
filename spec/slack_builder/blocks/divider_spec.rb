# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Divider do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      divider
    end
  end

  let(:expected_blocks) do
    [
      { type: 'divider' },
    ]
  end

  it { is_expected.to eq(expected_blocks) }
end
