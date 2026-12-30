# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Section do
  subject(:element) { described_class.new(&blocks) }

  let(:blocks) do
    proc do
      fields do
        plain_text 'Hello'
        mrkdwn 'World'
      end
    end
  end

  let(:expected_fields) do
    [
      {
        type: 'plain_text',
        text: 'Hello',
        emoji: true,
      },
      {
        type: 'mrkdwn',
        text: 'World',
        verbatim: false,
      },
    ]
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'section',
        fields: expected_fields,
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'without fields' do
      let(:element) { described_class.new('Hello world') }

      let(:expected_attributes) do
        {
          type: 'section',
          text: {
            type: 'mrkdwn',
            text: 'Hello world',
            verbatim: false,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a text provided as argument' do
      let(:element) { described_class.new('Hello world', verbatim: true, &blocks) }

      let(:expected_attributes) do
        {
          type: 'section',
          text: {
            type: 'mrkdwn',
            text: 'Hello world',
            verbatim: true,
          },
          fields: expected_fields,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with expand option' do
      let(:element) { described_class.new('Hello world', expand: true) }

      let(:expected_attributes) do
        {
          type: 'section',
          text: {
            type: 'mrkdwn',
            text: 'Hello world',
            verbatim: false,
          },
          expand: true,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a text defined as block' do
      let(:blocks) do
        proc do
          text do
            plain_text 'Bar', emoji: false
          end

          fields do
            plain_text 'Hello'
            mrkdwn 'World'
          end
        end
      end

      let(:expected_attributes) do
        {
          type: 'section',
          text: {
            type: 'plain_text',
            text: 'Bar',
            emoji: false,
          },
          fields: expected_fields,
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a text provided as string in the block' do
      let(:blocks) do
        proc do
          text 'Bar'
        end
      end

      let(:expected_attributes) do
        {
          type: 'section',
          text: {
            type: 'mrkdwn',
            text: 'Bar',
            verbatim: false,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a verbatim text provided as string in the block' do
      let(:blocks) do
        proc do
          text 'Bar', verbatim: true
        end
      end

      let(:expected_attributes) do
        {
          type: 'section',
          text: {
            type: 'mrkdwn',
            text: 'Bar',
            verbatim: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a text provided as argument and a text call without a string nor a block' do
      let(:element) do
        described_class.new('Hello world') do
          text
        end
      end

      let(:expected_attributes) do
        {
          type: 'section',
          text: {
            type: 'mrkdwn',
            text: 'Hello world',
            verbatim: false,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with an accessory' do
      let(:blocks) do
        proc do
          fields do
            plain_text 'Hello'
            mrkdwn 'World'
          end

          accessory do
            button 'Click me', url: 'https://example.com'
          end
        end
      end

      let(:expected_attributes) do
        {
          type: 'section',
          fields: expected_fields,
          accessory: {
            type: 'button',
            text: {
              type: 'plain_text',
              text: 'Click me',
              emoji: true,
            },
            url: 'https://example.com',
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a slack_file_id on the accessory image' do
      let(:blocks) do
        proc do
          accessory do
            image alt_text: 'Borant logo' do
              slack_file_id 'F0123456789'
            end
          end
        end
      end

      let(:expected_attributes) do
        {
          type: 'section',
          accessory: {
            type: 'image',
            slack_file: {
              id: 'F0123456789',
            },
            alt_text: 'Borant logo',
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with a text provided as argument and as block' do
      let(:element) do
        described_class.new('Hello world') do
          text do
            plain_text 'Bar'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Section text is already set') }
    end

    context 'with a text provided as argument and as string in the block' do
      let(:element) do
        described_class.new('Hello world') do
          text 'Bar'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Section text is already set') }
    end

    context 'with a text provided as string and as block' do
      let(:blocks) do
        proc do
          text 'Bar' do
            plain_text 'Baz'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Section text accepts a string or a block, not both') }
    end

    context 'with a text option and a text block' do
      let(:blocks) do
        proc do
          text verbatim: true do
            mrkdwn 'Bar'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Section text accepts a string or a block, not both') }
    end

    context 'with two elements in the text block' do
      let(:blocks) do
        proc do
          text do
            mrkdwn 'Foo'
            plain_text 'Bar'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Section text accepts a single element') }
    end

    context 'with two fields blocks' do
      let(:blocks) do
        proc do
          fields do
            mrkdwn 'Foo'
          end

          fields do
            mrkdwn 'Bar'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Section fields are already set') }
    end

    context 'with two accessory blocks' do
      let(:blocks) do
        proc do
          accessory do
            button 'Click me', url: 'https://example.com'
          end

          accessory do
            button 'Click me too', url: 'https://example.com'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Section accessory is already set') }
    end

    context 'with two elements in the accessory block' do
      let(:blocks) do
        proc do
          accessory do
            image 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz'
            button 'Click me', url: 'https://example.com'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Section accessory accepts a single element') }
    end

    context 'with a title on the accessory image' do
      let(:blocks) do
        proc do
          accessory do
            image 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', title: 'Hello'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :title') }
    end
  end

  include_examples 'serializable element'
end
