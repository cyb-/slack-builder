# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Attachment do
  subject(:attachment) { described_class.new(&blocks) }

  include_context 'with all blocks'

  it 'is not converted to the array of its blocks' do
    expect(Array(attachment)).to eq([attachment])
  end

  describe '#to_h' do
    subject { attachment.to_h }

    let(:expected_payload) do
      {
        blocks: expected_blocks,
      }
    end

    it { is_expected.to eq(expected_payload) }
  end

  describe '#to_hash' do
    subject { attachment.to_hash }

    it { is_expected.to eq(attachment.to_h) }
  end

  describe '#as_json' do
    subject { attachment.as_json }

    it { is_expected.to eq(attachment.to_h) }
  end

  describe '#to_json' do
    subject { attachment.to_json }

    it { is_expected.to eq(attachment.to_h.to_json) }

    context 'when called by JSON.generate' do
      subject { JSON.generate(attachment) }

      it { is_expected.to eq(attachment.to_h.to_json) }
    end
  end
end
