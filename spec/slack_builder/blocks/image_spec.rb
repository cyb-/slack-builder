# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Image do
  subject(:element) { described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz') }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'image',
        image_url: 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif',
        alt_text: 'Foo bar baz',
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with a title' do
      let(:element) { described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', title: 'Hello') }

      let(:expected_attributes) do
        {
          type: 'image',
          image_url: 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif',
          alt_text: 'Foo bar baz',
          title: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a title without emoji provided as string in the block' do
      let(:element) do
        described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz') do
          title 'Hello', emoji: false
        end
      end

      let(:expected_attributes) do
        {
          type: 'image',
          image_url: 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif',
          alt_text: 'Foo bar baz',
          title: {
            type: 'plain_text',
            text: 'Hello',
            emoji: false,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a title provided as argument and a title call without a string' do
      let(:element) do
        described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', title: 'Hello') do
          title
        end
      end

      let(:expected_attributes) do
        {
          type: 'image',
          image_url: 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif',
          alt_text: 'Foo bar baz',
          title: {
            type: 'plain_text',
            text: 'Hello',
            emoji: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with an image_url provided in the block' do
      let(:element) do
        described_class.new(alt_text: 'Foo bar baz') do
          image_url 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif'
        end
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with an image_url provided as argument and a nil image_url in the block' do
      let(:element) do
        described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz') do
          image_url nil
        end
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a slack_file_url' do
      let(:element) do
        described_class.new(alt_text: 'An incredibly cute kitten.', title: 'Please enjoy this photo of a kitten', block_id: 'image4') do
          slack_file_url 'https://files.slack.com/files-pri/T0123456-F0123456/xyz.png'
        end
      end

      let(:expected_attributes) do
        {
          type: 'image',
          block_id: 'image4',
          slack_file: {
            url: 'https://files.slack.com/files-pri/T0123456-F0123456/xyz.png',
          },
          alt_text: 'An incredibly cute kitten.',
          title: {
            type: 'plain_text',
            text: 'Please enjoy this photo of a kitten',
            emoji: true,
          },
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a nil slack_file_url and a nil slack_file_id in the block' do
      let(:element) do
        described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz') do
          slack_file_url nil
          slack_file_id nil
        end
      end

      it { is_expected.to eq(expected_attributes) }
    end
  end

  describe '.new' do
    context 'with an emoji option' do
      let(:element) { described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', title: 'Hello', emoji: false) }

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :emoji') }
    end

    context 'with a title provided as argument and as string in the block' do
      let(:element) do
        described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', title: 'Hello') do
          title 'Hello'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Image title is already set') }
    end

    context 'with an image_url provided as argument and in the block' do
      let(:element) do
        described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz') do
          image_url 'https://example.com/other.png'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Image image_url is already set') }
    end

    context 'with two slack_file_ids' do
      let(:element) do
        described_class.new(alt_text: 'Foo bar baz') do
          slack_file_id 'F0123456789'
          slack_file_id 'F9876543210'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Image slack_file is already set') }
    end

    context 'with a slack_file_id and a slack_file_url' do
      let(:element) do
        described_class.new(alt_text: 'Foo bar baz') do
          slack_file_id 'F0123456789'
          slack_file_url 'https://files.slack.com/files-pri/T0123456-F0123456/xyz.png'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Image slack_file is already set') }
    end

    context 'with a custom evaluator' do
      around do |example|
        evaluator = SlackBuilder.configuration.evaluator
        example.run
      ensure
        SlackBuilder.configure { |config| config.evaluator = evaluator }
      end

      let(:element) do
        described_class.new(alt_text: 'Foo bar baz') do
          slack_file_id 'F0123456789'
        end
      end

      let(:evaluated) { [] }

      before do
        SlackBuilder.configure do |config|
          config.evaluator = lambda do |dsl, &blk|
            evaluated << dsl.class
            dsl.instance_exec(&blk)
          end
        end
      end

      it 'evaluates the block through it' do
        expect { element }.to change { evaluated }.from([]).to([described_class])
      end
    end
  end

  include_examples 'serializable element'
end
