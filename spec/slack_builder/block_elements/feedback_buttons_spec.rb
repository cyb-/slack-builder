# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::BlockElements::FeedbackButtons do
  subject(:element) { described_class.new(action_id: 'answer_feedback', &blocks) }

  let(:blocks) do
    proc do
      positive_button 'Good answer', value: 'positive'
      negative_button 'Bad answer', value: 'negative', accessibility_label: 'Report a bad answer', emoji: false
    end
  end

  let(:expected_buttons) do
    {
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
          emoji: false,
        },
        value: 'negative',
        accessibility_label: 'Report a bad answer',
      },
    }
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'feedback_buttons',
        action_id: 'answer_feedback',
        **expected_buttons,
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'when disabled' do
      let(:element) { described_class.new(disabled: true, disabled_reason: 'The thread is closed', &blocks) }

      let(:expected_attributes) do
        {
          type: 'feedback_buttons',
          **expected_buttons,
          disabled: true,
          disabled_reason: {
            type: 'plain_text',
            text: 'The thread is closed',
            emoji: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with a block_id' do
      let(:element) { described_class.new(block_id: 'world', &blocks) }

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :block_id') }
    end

    context 'with two positive buttons' do
      let(:blocks) do
        proc do
          positive_button 'Good answer', value: 'positive'
          positive_button 'Great answer', value: 'great'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Feedback buttons positive_button is already set') }
    end

    context 'with two negative buttons' do
      let(:blocks) do
        proc do
          negative_button 'Bad answer', value: 'negative'
          negative_button 'Wrong answer', value: 'wrong'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Feedback buttons negative_button is already set') }
    end
  end

  include_examples 'serializable element'
end
