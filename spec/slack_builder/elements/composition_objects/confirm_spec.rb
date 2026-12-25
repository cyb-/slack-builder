# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::CompositionObjects::Confirm do
  subject(:element) do
    described_class.new('Roll back the deploy?', text: 'This *cannot* be undone.', confirm: 'Roll back', deny: 'Cancel')
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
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
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with a style' do
      let(:element) do
        described_class.new('Roll back the deploy?', text: 'This *cannot* be undone.', confirm: 'Roll back', deny: 'Cancel', style: :danger)
      end

      it { is_expected.to eq(expected_attributes.merge(style: 'danger')) }
    end

    context 'without a text' do
      let(:element) { described_class.new('Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel') }

      it { is_expected.to eq(expected_attributes.except(:text)) }
    end

    context 'with a text defined as block' do
      let(:element) do
        described_class.new('Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel') do
          text { plain_text 'This cannot be undone.', emoji: false }
        end
      end

      let(:expected_text) do
        {
          type: 'plain_text',
          text: 'This cannot be undone.',
          emoji: false,
        }
      end

      it { is_expected.to eq(expected_attributes.merge(text: expected_text)) }
    end

    context 'with a text provided as string in the block' do
      let(:element) do
        described_class.new('Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel') do
          text 'This *cannot* be undone.'
        end
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a verbatim text provided as string in the block' do
      let(:element) do
        described_class.new('Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel') do
          text 'This *cannot* be undone.', verbatim: true
        end
      end

      let(:expected_text) do
        {
          type: 'mrkdwn',
          text: 'This *cannot* be undone.',
          verbatim: true,
        }
      end

      it { is_expected.to eq(expected_attributes.merge(text: expected_text)) }
    end

    context 'with a text provided as argument and a text call without a string nor a block' do
      let(:element) do
        described_class.new('Roll back the deploy?', text: 'This *cannot* be undone.', confirm: 'Roll back', deny: 'Cancel') do
          text
        end
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with a text provided as argument and as block' do
      let(:element) do
        described_class.new('Roll back the deploy?', text: 'This *cannot* be undone.', confirm: 'Roll back', deny: 'Cancel') do
          text { plain_text 'This cannot be undone.' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Confirm text is already set') }
    end

    context 'with a text provided as argument and as string in the block' do
      let(:element) do
        described_class.new('Roll back the deploy?', text: 'This *cannot* be undone.', confirm: 'Roll back', deny: 'Cancel') do
          text 'This cannot be undone.'
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Confirm text is already set') }
    end

    context 'with a text provided as string and as block' do
      let(:element) do
        described_class.new('Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel') do
          text('This *cannot* be undone.') { plain_text 'This cannot be undone.' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Confirm text accepts a string or a block, not both') }
    end

    context 'with a text option and a text block' do
      let(:element) do
        described_class.new('Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel') do
          text(verbatim: true) { mrkdwn 'This *cannot* be undone.' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Confirm text accepts a string or a block, not both') }
    end

    context 'with two text blocks' do
      let(:element) do
        described_class.new('Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel') do
          text { mrkdwn 'This *cannot* be undone.' }
          text { plain_text 'This cannot be undone.' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Confirm text is already set') }
    end

    context 'with two elements in the text block' do
      let(:element) do
        described_class.new('Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel') do
          text do
            mrkdwn 'This *cannot* be undone.'
            plain_text 'This cannot be undone.'
          end
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Confirm text accepts a single element') }
    end
  end
end
