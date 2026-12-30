# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::BlockElements::Button do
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

    context 'with a confirm' do
      let(:element) do
        described_class.new('Roll back') do
          confirm 'Roll back the deploy?', text: 'This *cannot* be undone.', confirm: 'Roll back', deny: 'Cancel', style: :danger
        end
      end

      let(:expected_attributes) do
        {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Roll back',
            emoji: true,
          },
          confirm: {
            title: {
              type: 'plain_text',
              text: 'Roll back the deploy?',
              emoji: true,
            },
            text: {
              type: 'mrkdwn',
              text: 'This *cannot* be undone.',
              verbatim: false,
            },
            confirm: {
              type: 'plain_text',
              text: 'Roll back',
              emoji: true,
            },
            deny: {
              type: 'plain_text',
              text: 'Cancel',
              emoji: true,
            },
            style: 'danger',
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with a block_id' do
      let(:element) { described_class.new('Hello', block_id: 'world') }

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :block_id') }
    end

    context 'with two confirms' do
      let(:element) do
        described_class.new('Roll back') do
          confirm 'Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel'
          confirm 'Really?', confirm: 'Yes', deny: 'No'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Button confirm is already set') }
    end

    context 'with a custom evaluator' do
      around do |example|
        evaluator = SlackBuilder.configuration.evaluator
        example.run
      ensure
        SlackBuilder.configure { |config| config.evaluator = evaluator }
      end

      let(:element) do
        described_class.new('Roll back') do
          confirm 'Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel' do
            text { plain_text 'This cannot be undone.' }
          end
        end
      end

      let(:evaluated) { [] }

      let(:expected_evaluated) do
        [
          described_class,
          SlackBuilder::CompositionObjects::Confirm,
          SlackBuilder::CompositionObjects::Confirm::Text,
        ]
      end

      before do
        SlackBuilder.configure do |config|
          config.evaluator = lambda do |dsl, &blk|
            evaluated << dsl.class
            dsl.instance_exec(&blk)
          end
        end
      end

      it 'evaluates every DSL block through it' do
        expect { element }.to change { evaluated }.from([]).to(expected_evaluated)
      end
    end
  end

  include_examples 'serializable element'
end
