# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::CompositionObjects::SlackFile do
  subject(:element) { described_class.new(url: 'https://files.slack.com/files-pri/T0123456-F0123456/xyz.png') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        url: 'https://files.slack.com/files-pri/T0123456-F0123456/xyz.png',
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with an id' do
      let(:element) { described_class.new(id: 'F0123456789') }

      it { is_expected.to eq(id: 'F0123456789') }
    end
  end
end
