# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::Divider do
  subject { appendable.to_a }

  include_context 'with an appendable'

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
