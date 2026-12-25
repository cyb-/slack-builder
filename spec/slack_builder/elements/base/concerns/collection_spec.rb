# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::Base::Concerns::Collection do
  subject(:collection) do
    klass.new do
      test 'Foo'
    end
  end

  let(:klass) do
    Class.new do
      include SlackBuilder::Elements::Base::Concerns::Collection

      const_set('TestElement', Class.new(SlackBuilder::Elements::Base::TextElement) do
        const_set('TYPE', 'world')
      end)

      def to_a
        serialized_elements
      end

      def test(...)
        add self.class::TestElement.new(...)
      end
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'world',
        text: 'Foo',
      },
    ]
  end

  it { is_expected.not_to respond_to(:to_h) }

  it 'defines neither to_a nor to_ary' do
    expect(described_class.public_instance_methods).not_to include(:to_a, :to_ary)
  end

  describe '#to_a' do
    subject { collection.to_a }

    it { is_expected.to eq(expected_blocks) }
  end

  describe '#append' do
    let(:blocks) do
      proc do
        test 'Bar'
      end
    end

    let(:new_blocks) do
      [
        {
          type: 'world',
          text: 'Bar',
        },
      ]
    end

    it 'appends the elements', :aggregate_failures do
      expect(collection.to_a).to eq(expected_blocks)
      collection.append(&blocks)
      expect(collection.to_a).to eq(expected_blocks + new_blocks)
    end
  end

  describe '#add' do
    context 'with an object that is not an element' do
      it { expect { collection.__send__(:add, 'Foo') }.to raise_error(SlackBuilder::Error, 'Invalid element') }
    end
  end
end
