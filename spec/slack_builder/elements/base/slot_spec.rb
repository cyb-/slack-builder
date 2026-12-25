# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::Base::Slot do
  subject(:slot) { klass.new(&blocks) }

  let(:klass) do
    Class.new(described_class) do
      const_set('LABEL', 'Test slot')

      const_set('TestElement', Class.new(SlackBuilder::Elements::Base::TextElement) do
        const_set('TYPE', 'world')
      end)

      def test(...)
        add self.class::TestElement.new(...)
      end
    end
  end

  let(:blocks) do
    proc do
      test 'Foo'
    end
  end

  describe '.new' do
    context 'with two elements' do
      let(:blocks) do
        proc do
          test 'Foo'
          test 'Bar'
        end
      end

      it { expect { slot }.to raise_error(SlackBuilder::Error, 'Test slot accepts a single element') }
    end
  end

  describe '#empty?' do
    it { is_expected.not_to be_empty }

    context 'without an element' do
      let(:blocks) { proc {} }

      it { is_expected.to be_empty }
    end

    context 'without a block' do
      subject(:slot) { klass.new }

      it { is_expected.to be_empty }
    end
  end

  describe '#to_h' do
    subject { slot.to_h }

    it { is_expected.to eq(type: 'world', text: 'Foo') }

    context 'with a block module' do
      let(:klass) do
        Class.new(described_class) do
          const_set('LABEL', 'Test slot')

          include SlackBuilder::Blocks::Divider
        end
      end

      let(:blocks) do
        proc do
          divider
        end
      end

      it { is_expected.to eq(type: 'divider') }
    end
  end
end
