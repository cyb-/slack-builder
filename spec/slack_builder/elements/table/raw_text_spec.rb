# frozen_string_literal: true

require 'spec_helper'
require 'slack_builder/elements/table'

RSpec.describe SlackBuilder::Elements::Table::RawText do
  subject(:element) { described_class.new('Repository') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'raw_text',
        text: 'Repository',
      }
    end

    it { is_expected.to eq(expected_attributes) }
  end

  include_examples 'serializable element'
end
