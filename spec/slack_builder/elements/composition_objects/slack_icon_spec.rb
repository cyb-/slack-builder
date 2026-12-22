# frozen_string_literal: true

require 'spec_helper'
require 'slack_builder/elements/composition_objects/slack_icon'

RSpec.describe SlackBuilder::Elements::CompositionObjects::SlackIcon do
  subject(:element) { described_class.new(:bug) }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'icon',
        name: 'bug',
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with a hyphenated name' do
      let(:element) { described_class.new(:'thumbs-up') }

      it { is_expected.to eq(expected_attributes.merge(name: 'thumbs-up')) }
    end
  end

  include_examples 'serializable element'
end
