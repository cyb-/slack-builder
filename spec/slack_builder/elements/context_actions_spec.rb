# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::ContextActions do
  subject(:element) { described_class.new(&blocks) }

  let(:blocks) do
    proc do
      feedback_buttons action_id: 'answer_feedback' do
        positive_button 'Good answer', value: 'positive'
        negative_button 'Bad answer', value: 'negative'
      end
      icon_button 'Delete', icon: :trash, action_id: 'delete' do
        confirm 'Delete this answer?', confirm: 'Delete', deny: 'Cancel'
      end
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'feedback_buttons',
        action_id: 'answer_feedback',
        positive_button: {
          text: {
            type: 'plain_text',
            text: 'Good answer',
            emoji: true,
          },
          value: 'positive',
        },
        negative_button: {
          text: {
            type: 'plain_text',
            text: 'Bad answer',
            emoji: true,
          },
          value: 'negative',
        },
      },
      {
        type: 'icon_button',
        icon: 'trash',
        text: {
          type: 'plain_text',
          text: 'Delete',
          emoji: true,
        },
        action_id: 'delete',
        confirm: {
          title: {
            type: 'plain_text',
            text: 'Delete this answer?',
            emoji: true,
          },
          confirm: {
            type: 'plain_text',
            text: 'Delete',
            emoji: true,
          },
          deny: {
            type: 'plain_text',
            text: 'Cancel',
            emoji: true,
          },
        },
      },
    ]
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'context_actions',
        elements: expected_blocks,
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'when feedback_buttons is called without arguments or a block' do
      let(:blocks) do
        proc do
          feedback_buttons
        end
      end

      let(:expected_attributes) do
        {
          type: 'context_actions',
          elements: [],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'when feedback_buttons is called with an action_id and without a block' do
      let(:blocks) do
        proc do
          feedback_buttons action_id: 'answer_feedback'
        end
      end

      let(:expected_attributes) do
        {
          type: 'context_actions',
          elements: [
            {
              type: 'feedback_buttons',
              action_id: 'answer_feedback',
            },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with a custom evaluator' do
      around do |example|
        evaluator = SlackBuilder.configuration.evaluator
        example.run
      ensure
        SlackBuilder.configure { |config| config.evaluator = evaluator }
      end

      let(:evaluated) { [] }

      let(:expected_evaluated) do
        [
          described_class,
          SlackBuilder::Elements::InteractiveElements::FeedbackButtons,
          SlackBuilder::Elements::InteractiveElements::IconButton,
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

  include_examples 'collection element'
  include_examples 'serializable element'
end
