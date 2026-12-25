# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::Container do
  subject(:element) { described_class.new('Deploy #42', &blocks) }

  let(:blocks) do
    proc do
      header 'Summary'
      section 'All checks passed :white_check_mark:'
      actions do
        button 'Open', url: 'https://example.com/deploys/42'
      end
    end
  end

  let(:expected_title) do
    {
      type: 'plain_text',
      text: 'Deploy #42',
      emoji: true,
    }
  end

  let(:expected_blocks) do
    [
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: 'Summary',
          emoji: true,
        },
      },
      {
        type: 'section',
        text: {
          type: 'mrkdwn',
          text: 'All checks passed :white_check_mark:',
          verbatim: false,
        },
      },
      {
        type: 'actions',
        elements: [
          {
            type: 'button',
            text: {
              type: 'plain_text',
              text: 'Open',
              emoji: true,
            },
            url: 'https://example.com/deploys/42',
          },
        ],
      },
    ]
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'container',
        title: expected_title,
        child_blocks: expected_blocks,
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with every option' do
      let(:element) do
        described_class.new('Deploy #42', subtitle: '*production*', width: :wide, is_collapsible: true,
                                          default_collapsed: true, has_header_divider: false, block_id: 'deploy_42') do
          icon 'https://example.com/logo.png', alt_text: 'App logo'
          divider
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          block_id: 'deploy_42',
          title: expected_title,
          subtitle: {
            type: 'mrkdwn',
            text: '*production*',
            verbatim: false,
          },
          icon: {
            type: 'image',
            image_url: 'https://example.com/logo.png',
            alt_text: 'App logo',
          },
          width: 'wide',
          is_collapsible: true,
          default_collapsed: true,
          has_header_divider: false,
          child_blocks: [
            { type: 'divider' },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a subtitle defined as block' do
      let(:element) do
        described_class.new('Deploy #42') do
          subtitle { plain_text '3 changes' }
          divider
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          title: expected_title,
          subtitle: {
            type: 'plain_text',
            text: '3 changes',
            emoji: true,
          },
          child_blocks: [
            { type: 'divider' },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a subtitle provided as string in the block' do
      let(:element) do
        described_class.new('Deploy #42') do
          subtitle '*production*'
          divider
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          title: expected_title,
          subtitle: {
            type: 'mrkdwn',
            text: '*production*',
            verbatim: false,
          },
          child_blocks: [
            { type: 'divider' },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a verbatim subtitle provided as string in the block' do
      let(:element) do
        described_class.new('Deploy #42') do
          subtitle '*production*', verbatim: true
          divider
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          title: expected_title,
          subtitle: {
            type: 'mrkdwn',
            text: '*production*',
            verbatim: true,
          },
          child_blocks: [
            { type: 'divider' },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a subtitle provided as argument and a subtitle call without a string nor a block' do
      let(:element) do
        described_class.new('Deploy #42', subtitle: '*production*') do
          subtitle
          divider
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          title: expected_title,
          subtitle: {
            type: 'mrkdwn',
            text: '*production*',
            verbatim: false,
          },
          child_blocks: [
            { type: 'divider' },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a rich text title' do
      let(:element) do
        described_class.new do
          rich_text_title do
            section do
              text 'Release notes for '
              text 'v2.4.1', code: true
            end
          end
          divider
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          rich_text_title: {
            type: 'rich_text',
            elements: [
              {
                type: 'rich_text_section',
                elements: [
                  {
                    type: 'text',
                    text: 'Release notes for ',
                  },
                  {
                    type: 'text',
                    text: 'v2.4.1',
                    style: {
                      code: true,
                    },
                  },
                ],
              },
            ],
          },
          child_blocks: [
            { type: 'divider' },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a title and a rich text title' do
      let(:element) do
        described_class.new('Deploy #42') do
          rich_text_title do
            section { text 'Checks' }
          end
          divider
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          title: expected_title,
          rich_text_title: {
            type: 'rich_text',
            elements: [
              {
                type: 'rich_text_section',
                elements: [
                  {
                    type: 'text',
                    text: 'Checks',
                  },
                ],
              },
            ],
          },
          child_blocks: [
            { type: 'divider' },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'when rich_text_title is called without arguments or a block' do
      let(:blocks) do
        proc do
          rich_text_title
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          title: expected_title,
          child_blocks: [],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'when rich_text_title is called with a nil block_id and without a block' do
      let(:blocks) do
        proc do
          rich_text_title block_id: nil
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          title: expected_title,
          child_blocks: [],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'when rich_text_title is called with a block_id and without a block' do
      let(:blocks) do
        proc do
          rich_text_title block_id: 'deploy_title'
        end
      end

      let(:expected_attributes) do
        {
          type: 'container',
          title: expected_title,
          rich_text_title: {
            type: 'rich_text',
            block_id: 'deploy_title',
            elements: [],
          },
          child_blocks: [],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with a subtitle provided as argument and as block' do
      let(:element) do
        described_class.new('Deploy #42', subtitle: '*production*') do
          subtitle { plain_text '3 changes' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Container subtitle is already set') }
    end

    context 'with a subtitle provided as argument and as string in the block' do
      let(:element) do
        described_class.new('Deploy #42', subtitle: '*production*') do
          subtitle '3 changes'
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Container subtitle is already set') }
    end

    context 'with a subtitle provided as string and as block' do
      let(:blocks) do
        proc do
          subtitle('*production*') { plain_text '3 changes' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Container subtitle accepts a string or a block, not both') }
    end

    context 'with a subtitle option and a subtitle block' do
      let(:blocks) do
        proc do
          subtitle(verbatim: true) { mrkdwn '*production*' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Container subtitle accepts a string or a block, not both') }
    end

    context 'with two subtitle blocks' do
      let(:blocks) do
        proc do
          subtitle { mrkdwn '*production*' }
          subtitle { plain_text '3 changes' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Container subtitle is already set') }
    end

    context 'with two elements in the subtitle block' do
      let(:blocks) do
        proc do
          subtitle do
            mrkdwn '*production*'
            plain_text '3 changes'
          end
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Container subtitle accepts a single element') }
    end

    context 'with two rich text titles' do
      let(:blocks) do
        proc do
          rich_text_title do
            section { text 'Checks' }
          end
          rich_text_title do
            section { text 'Release notes' }
          end
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Container rich_text_title is already set') }
    end

    context 'with two icons' do
      let(:blocks) do
        proc do
          icon 'https://example.com/logo.png', alt_text: 'App logo'
          icon 'https://example.com/avatar.png', alt_text: 'Avatar'
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Container icon is already set') }
    end
  end

  describe '.ancestors' do
    let(:block_modules) { SlackBuilder::Blocks.constants.map { |name| SlackBuilder::Blocks.const_get(name) } }
    let(:allowed_blocks) do
      [
        SlackBuilder::Blocks::Actions,
        SlackBuilder::Blocks::Context,
        SlackBuilder::Blocks::Divider,
        SlackBuilder::Blocks::Header,
        SlackBuilder::Blocks::Image,
        SlackBuilder::Blocks::RichText,
        SlackBuilder::Blocks::Section,
        SlackBuilder::Blocks::Video,
      ]
    end

    it 'includes only the block modules the docs allow' do
      expect(described_class.ancestors & block_modules).to match_array(allowed_blocks)
    end
  end

  include_examples 'collection element'
  include_examples 'serializable element'
end
