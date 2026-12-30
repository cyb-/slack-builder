# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::BlockElements::Image do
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

    context 'with a slack_file_id' do
      let(:element) do
        described_class.new(alt_text: 'Slack file object.') do
          slack_file_id 'F01234567'
        end
      end

      let(:expected_attributes) do
        {
          type: 'image',
          slack_file: {
            id: 'F01234567',
          },
          alt_text: 'Slack file object.',
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a slack_file_url' do
      let(:element) do
        described_class.new(alt_text: 'Slack file object.') do
          slack_file_url 'https://files.slack.com/files-pri/T0123456-F0123456/xyz.png'
        end
      end

      let(:expected_attributes) do
        {
          type: 'image',
          slack_file: {
            url: 'https://files.slack.com/files-pri/T0123456-F0123456/xyz.png',
          },
          alt_text: 'Slack file object.',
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
    context 'with a title' do
      let(:element) { described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', title: 'Hello') }

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :title') }
    end

    context 'with a block_id' do
      let(:element) { described_class.new('https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo bar baz', block_id: 'world') }

      it { expect { element }.to raise_error(ArgumentError, 'unknown keyword: :block_id') }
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
