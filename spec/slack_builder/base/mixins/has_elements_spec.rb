# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Base::Mixins::HasElements do
  subject(:element) do
    klass.new do
      test 'Foo'
    end
  end

  let(:klass) do
    Class.new(SlackBuilder::Base::Element) do
      include SlackBuilder::Base::Mixins::HasElements
      const_set('TYPE', 'hello')

      const_set('TestElement', Class.new(SlackBuilder::Base::Element) do
        const_set('TYPE', 'world')

        def initialize(text)
          @text = text
          super()
        end

        def to_h
          super.merge(text: @text)
        end
      end)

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

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'hello',
        elements: expected_blocks,
      }
    end

    it { is_expected.to eq(expected_attributes) }
  end

  include_examples 'appendable element'
  include_examples 'serializable element'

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
      expect(element.to_h[:elements]).to eq(expected_blocks)
      element.append(&blocks)
      expect(element.to_h[:elements]).to eq(expected_blocks + new_blocks)
    end
  end
end
