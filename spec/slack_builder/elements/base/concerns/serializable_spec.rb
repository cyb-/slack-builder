# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::Base::Concerns::Serializable do
  subject(:serializable) { klass.new }

  let(:klass) do
    Class.new do
      include SlackBuilder::Elements::Base::Concerns::Serializable

      def to_h
        { type: 'hello', elements: [{ type: 'world', text: 'Foo' }] }
      end
    end
  end

  let(:expected_json) { '{"type":"hello","elements":[{"type":"world","text":"Foo"}]}' }

  describe '#to_hash' do
    subject { serializable.to_hash }

    it { is_expected.to eq(serializable.to_h) }
  end

  describe '#as_json' do
    subject { serializable.as_json }

    it { is_expected.to eq(serializable.to_h) }
  end

  describe '#to_json' do
    subject { serializable.to_json }

    it { is_expected.to eq(expected_json) }

    context 'when called by JSON.generate' do
      subject { JSON.generate(serializable) }

      it { is_expected.to eq(expected_json) }
    end
  end
end
