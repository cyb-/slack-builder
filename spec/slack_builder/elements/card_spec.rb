# frozen_string_literal: true

require 'spec_helper'
require 'slack_builder/elements/card'

RSpec.describe SlackBuilder::Elements::Card do
  subject(:element) { described_class.new(**attributes, &blocks) }

  let(:attributes) do
    {
      title: 'Quarterly planning',
      subtitle: 'Thursday, 10:00 AM',
      body: 'Bring your *roadmap* updates.',
      subtext: 'Room _4B_',
      slack_icon: :calendar,
      block_id: 'planning',
    }
  end

  let(:blocks) do
    proc do
      hero_image 'https://example.com/hero.png', alt_text: 'Planning board'
      actions do
        button 'Decline', action_id: 'decline', style: :danger
        button 'Accept', action_id: 'accept', style: :primary
      end
    end
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'card',
        block_id: 'planning',
        hero_image: { type: 'image', image_url: 'https://example.com/hero.png', alt_text: 'Planning board' },
        slack_icon: { type: 'icon', name: 'calendar' },
        title: { type: 'mrkdwn', text: 'Quarterly planning', verbatim: false },
        subtitle: { type: 'mrkdwn', text: 'Thursday, 10:00 AM', verbatim: false },
        body: { type: 'mrkdwn', text: 'Bring your *roadmap* updates.', verbatim: false },
        subtext: { type: 'mrkdwn', text: 'Room _4B_', verbatim: false },
        actions: [
          { type: 'button', text: { type: 'plain_text', text: 'Decline', emoji: true }, action_id: 'decline', style: 'danger' },
          { type: 'button', text: { type: 'plain_text', text: 'Accept', emoji: true }, action_id: 'accept', style: 'primary' },
        ],
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with texts defined as blocks' do
      let(:attributes) { {} }

      let(:blocks) do
        proc do
          title { plain_text 'Pro' }
          subtitle { plain_text 'Most popular :star:', emoji: false }
          body { mrkdwn '$25 per *month*', verbatim: true }
          subtext { plain_text 'Billed yearly' }
        end
      end

      let(:expected_attributes) do
        {
          type: 'card',
          title: { type: 'plain_text', text: 'Pro', emoji: true },
          subtitle: { type: 'plain_text', text: 'Most popular :star:', emoji: false },
          body: { type: 'mrkdwn', text: '$25 per *month*', verbatim: true },
          subtext: { type: 'plain_text', text: 'Billed yearly', emoji: true },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with an icon' do
      let(:attributes) { {} }

      let(:blocks) do
        proc do
          icon 'https://example.com/pro.png', alt_text: 'Pro plan'
        end
      end

      let(:expected_attributes) do
        {
          type: 'card',
          icon: { type: 'image', image_url: 'https://example.com/pro.png', alt_text: 'Pro plan' },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with both icon and slack_icon' do
      let(:attributes) { { slack_icon: :calendar } }

      let(:blocks) do
        proc do
          icon 'https://example.com/pro.png', alt_text: 'Pro plan'
        end
      end

      let(:expected_attributes) do
        {
          type: 'card',
          icon: { type: 'image', image_url: 'https://example.com/pro.png', alt_text: 'Pro plan' },
          slack_icon: { type: 'icon', name: 'calendar' },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a hyphenated slack_icon' do
      let(:attributes) { { slack_icon: :'star-filled' } }
      let(:blocks) { nil }

      it { is_expected.to eq(type: 'card', slack_icon: { type: 'icon', name: 'star-filled' }) }
    end

    context 'with a confirm on a button' do
      let(:attributes) { {} }

      let(:blocks) do
        proc do
          actions do
            button 'Delete', action_id: 'delete' do
              confirm 'Delete?', text: 'Sure?', confirm: 'Delete', deny: 'Cancel'
            end
          end
        end
      end

      let(:expected_attributes) do
        {
          type: 'card',
          actions: [
            {
              type: 'button',
              text: { type: 'plain_text', text: 'Delete', emoji: true },
              action_id: 'delete',
              confirm: {
                title: { type: 'plain_text', text: 'Delete?', emoji: true },
                text: { type: 'mrkdwn', text: 'Sure?', verbatim: false },
                confirm: { type: 'plain_text', text: 'Delete', emoji: true },
                deny: { type: 'plain_text', text: 'Cancel', emoji: true },
              },
            },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'without fields' do
      let(:attributes) { {} }
      let(:blocks) { nil }

      it { is_expected.to eq(type: 'card') }
    end

    context 'when the text and actions methods are called without a block' do
      let(:attributes) { {} }

      let(:blocks) do
        proc do
          title
          subtitle
          body
          subtext
          actions
        end
      end

      it { is_expected.to eq(type: 'card') }
    end
  end

  describe '.new' do
    context 'with a title provided as argument and as block' do
      let(:blocks) do
        proc do
          title { plain_text 'Pro' }
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card title is already set') }
    end

    context 'with a subtitle provided as argument and as block' do
      let(:blocks) do
        proc do
          subtitle { plain_text 'Most popular' }
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card subtitle is already set') }
    end

    context 'with a body provided as argument and as block' do
      let(:blocks) do
        proc do
          body { plain_text '$25 per month' }
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card body is already set') }
    end

    context 'with a subtext provided as argument and as block' do
      let(:blocks) do
        proc do
          subtext { plain_text 'Billed yearly' }
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card subtext is already set') }
    end

    context 'with two title blocks' do
      let(:attributes) { {} }

      let(:blocks) do
        proc do
          title { mrkdwn '*Pro*' }
          title { plain_text 'Pro' }
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card title is already set') }
    end

    context 'with two elements in the title block' do
      let(:attributes) { {} }

      let(:blocks) do
        proc do
          title do
            mrkdwn '*Pro*'
            plain_text 'Pro'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card title accepts a single element') }
    end

    context 'with two elements in the subtitle block' do
      let(:attributes) { {} }

      let(:blocks) do
        proc do
          subtitle do
            mrkdwn '*Most* popular'
            plain_text 'Most popular'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card subtitle accepts a single element') }
    end

    context 'with two elements in the body block' do
      let(:attributes) { {} }

      let(:blocks) do
        proc do
          body do
            mrkdwn '$25 per *month*'
            plain_text '$25 per month'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card body accepts a single element') }
    end

    context 'with two elements in the subtext block' do
      let(:attributes) { {} }

      let(:blocks) do
        proc do
          subtext do
            mrkdwn 'Billed _yearly_'
            plain_text 'Billed yearly'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card subtext accepts a single element') }
    end

    context 'with two hero images' do
      let(:blocks) do
        proc do
          hero_image 'https://example.com/hero.png', alt_text: 'Planning board'
          hero_image 'https://example.com/team.png', alt_text: 'Team'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card hero_image is already set') }
    end

    context 'with two icons' do
      let(:blocks) do
        proc do
          icon 'https://example.com/pro.png', alt_text: 'Pro plan'
          icon 'https://example.com/team.png', alt_text: 'Team'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card icon is already set') }
    end

    context 'with two actions blocks' do
      let(:blocks) do
        proc do
          actions { button 'Decline', action_id: 'decline' }
          actions { button 'Accept', action_id: 'accept' }
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Card actions are already set') }
    end
  end

  include_examples 'serializable element'
end
