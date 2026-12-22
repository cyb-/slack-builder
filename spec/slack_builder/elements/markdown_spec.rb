# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::Markdown do
  subject(:element) { described_class.new("## Summary\n\n**3** deploys today") }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'markdown',
        text: "## Summary\n\n**3** deploys today",
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with a block_id' do
      let(:element) { described_class.new('**Hello**', block_id: 'summary') }

      let(:expected_attributes) do
        {
          type: 'markdown',
          block_id: 'summary',
          text: '**Hello**',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  include_examples 'serializable element'
end
