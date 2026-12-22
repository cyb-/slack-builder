# frozen_string_literal: true

require 'spec_helper'
require 'slack_builder/elements/table'

RSpec.describe SlackBuilder::Elements::Table::RawNumber do
  subject(:element) { described_class.new(1234, text: '1,234') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'raw_number',
        value: 1234,
        text: '1,234',
      }
    end

    it { is_expected.to eq(expected_attributes) }
  end

  include_examples 'serializable element'
end
