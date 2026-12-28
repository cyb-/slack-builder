# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Evaluator::InstanceExec do
  describe '.call' do
    let(:dsl) { SlackBuilder::Elements::Actions.new }

    let(:expected_elements) do
      [
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Click me',
            emoji: true,
          },
          url: 'https://example.com',
        },
      ]
    end

    it 'evaluates the block with the DSL object as self' do
      described_class.call(dsl) { button 'Click me', url: 'https://example.com' }

      expect(dsl.to_h[:elements]).to eq(expected_elements)
    end

    it 'does not reach the methods of the block receiver' do
      expect { described_class.call(dsl) { expected_elements } }.to raise_error(NameError, /expected_elements/)
    end
  end
end
