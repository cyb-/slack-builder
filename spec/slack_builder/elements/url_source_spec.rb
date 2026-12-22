# frozen_string_literal: true

require 'spec_helper'
require 'slack_builder/elements/url_source'

RSpec.describe SlackBuilder::Elements::UrlSource do
  subject(:element) { described_class.new('https://example.com/logs', text: 'Deploy logs') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'url',
        url: 'https://example.com/logs',
        text: 'Deploy logs',
      }
    end

    it { is_expected.to eq(expected_attributes) }
  end

  include_examples 'serializable element'
end
