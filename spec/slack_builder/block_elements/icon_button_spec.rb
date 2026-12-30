# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::BlockElements::IconButton do
  subject(:element) { described_class.new('Delete', icon: :trash, emoji: false) }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'icon_button',
        icon: 'trash',
        text: {
          type: 'plain_text',
          text: 'Delete',
          emoji: false,
        },
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with an action_id, a value and an accessibility_label' do
      let(:element) do
        described_class.new('Delete', icon: :trash, action_id: 'delete', value: '42', accessibility_label: 'Delete this answer')
      end

      let(:expected_attributes) do
        {
          type: 'icon_button',
          icon: 'trash',
          text: {
            type: 'plain_text',
            text: 'Delete',
            emoji: true,
          },
          action_id: 'delete',
          value: '42',
          accessibility_label: 'Delete this answer',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with visible_to_user_ids' do
      let(:element) { described_class.new('Delete', icon: :trash, visible_to_user_ids: %w[U0123ABC U0456DEF]) }

      let(:expected_attributes) do
        {
          type: 'icon_button',
          icon: 'trash',
          text: {
            type: 'plain_text',
            text: 'Delete',
            emoji: true,
          },
          visible_to_user_ids: %w[U0123ABC U0456DEF],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'when disabled' do
      let(:element) { described_class.new('Delete', icon: :trash, disabled: true, disabled_reason: 'Only the author can delete it') }

      let(:expected_attributes) do
        {
          type: 'icon_button',
          icon: 'trash',
          text: {
            type: 'plain_text',
            text: 'Delete',
            emoji: true,
          },
          disabled: true,
          disabled_reason: {
            type: 'plain_text',
            text: 'Only the author can delete it',
            emoji: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a confirm' do
      let(:element) do
        described_class.new('Delete', icon: :trash) do
          confirm 'Delete this answer?', text: 'It will disappear for *everyone*.', confirm: 'Delete', deny: 'Cancel', style: :danger
        end
      end

      let(:expected_attributes) do
        {
          type: 'icon_button',
          icon: 'trash',
          text: {
            type: 'plain_text',
            text: 'Delete',
            emoji: true,
          },
          confirm: {
            title: {
              type: 'plain_text',
              text: 'Delete this answer?',
              emoji: true,
            },
            text: {
              type: 'mrkdwn',
              text: 'It will disappear for *everyone*.',
              verbatim: false,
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
            style: 'danger',
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with a block_id' do
      let(:element) { described_class.new('Delete', icon: :trash, block_id: 'world') }

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :block_id') }
    end

    context 'with two confirms' do
      let(:element) do
        described_class.new('Delete', icon: :trash) do
          confirm 'Delete this answer?', confirm: 'Delete', deny: 'Cancel'
          confirm 'Really?', confirm: 'Yes', deny: 'No'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Icon button confirm is already set') }
    end
  end

  include_examples 'serializable element'
end
