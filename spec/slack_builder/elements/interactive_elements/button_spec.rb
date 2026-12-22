# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::InteractiveElements::Button do
  subject(:element) { described_class.new('Hello', emoji: false) }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'button',
        text: {
          type: 'plain_text',
          text: 'Hello',
          emoji: false,
        },
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with a url' do
      let(:element) { described_class.new('Hello', url: 'https://example.com') }

      let(:expected_attributes) do
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
          url: 'https://example.com',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a style' do
      let(:element) { described_class.new('Hello', style: :primary) }

      let(:expected_attributes) do
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
          style: 'primary',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with an action_id' do
      let(:element) { described_class.new('Hello', action_id: 'hello-1234') }

      let(:expected_attributes) do
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
          action_id: 'hello-1234',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a value' do
      let(:element) { described_class.new('Hello', value: 'hello-value') }

      let(:expected_attributes) do
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
          value: 'hello-value',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with an accessibility_label' do
      let(:element) { described_class.new('Hello', accessibility_label: 'Hello world') }

      let(:expected_attributes) do
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
          accessibility_label: 'Hello world',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with an agent_prompt' do
      let(:element) do
        described_class.new('Hello', agent_prompt: 'Summarize this thread.', agent_prompt_display: 'Summarize')
      end

      let(:expected_attributes) do
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
          agent_prompt: 'Summarize this thread.',
          agent_prompt_display: 'Summarize',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with visible_to_user_ids' do
      let(:element) { described_class.new('Hello', visible_to_user_ids: %w[U0123ABC U0456DEF]) }

      let(:expected_attributes) do
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
          visible_to_user_ids: %w[U0123ABC U0456DEF],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'when disabled' do
      let(:element) { described_class.new('Hello', disabled: true, disabled_reason: 'Nothing to roll back') }

      let(:expected_attributes) do
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
          disabled: true,
          disabled_reason: {
            type: 'plain_text',
            text: 'Nothing to roll back',
            emoji: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  include_examples 'serializable element'
end
