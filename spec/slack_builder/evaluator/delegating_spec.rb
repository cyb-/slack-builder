# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Evaluator::Delegating do
  subject(:notifier) { notifier_class.new }

  around do |example|
    evaluator = SlackBuilder.configuration.evaluator
    SlackBuilder.configure { |config| config.evaluator = described_class }
    example.run
  ensure
    SlackBuilder.configure { |config| config.evaluator = evaluator }
  end

  let(:notifier_class) do
    Class.new do
      def header_message
        SlackBuilder.message { header title }
      end

      def responding_message
        SlackBuilder.message { header title if respond_to?(:title) }
      end

      def attachment_message
        SlackBuilder.message do
          attachment do
            rich_text { section { text environment } }
          end
        end
      end

      def section_message
        SlackBuilder.message do
          section do
            text { mrkdwn "*#{title}*" }
            fields { plain_text environment }
            accessory { button 'Open', url: url }
          end
        end
      end

      def builder_section_message
        SlackBuilder.message do |message|
          message.section do
            text { mrkdwn "*#{title}*" }
            fields { plain_text environment }
            accessory { button 'Open', url: url }
          end
        end
      end

      def divider_message
        SlackBuilder.message { divider }
      end

      def unknown_message
        SlackBuilder.message { unknown }
      end

      def appended_message
        SlackBuilder.message do
          append { header title }
          header environment
        end
      end

      private

      def title
        'Deploy'
      end

      def environment
        'production'
      end

      def url
        'https://example.com'
      end

      def divider
        raise 'The builder method must win'
      end
    end
  end

  let(:expected_header) { { type: 'header', text: { type: 'plain_text', text: 'Deploy', emoji: true } } }

  let(:expected_section) do
    {
      type: 'section',
      text: { type: 'mrkdwn', text: '*Deploy*', verbatim: false },
      fields: [
        { type: 'plain_text', text: 'production', emoji: true },
      ],
      accessory: {
        type: 'button',
        text: { type: 'plain_text', text: 'Open', emoji: true },
        url: 'https://example.com',
      },
    }
  end

  let(:expected_attachment) do
    {
      blocks: [
        {
          type: 'rich_text',
          elements: [
            {
              type: 'rich_text_section',
              elements: [
                { type: 'text', text: 'production' },
              ],
            },
          ],
        },
      ],
    }
  end

  it 'forwards the methods unknown to the message to the block receiver' do
    expect(notifier.header_message.to_h[:blocks]).to eq([expected_header])
  end

  it 'forwards the methods unknown to the nested builders to the block receiver' do
    expect(notifier.attachment_message.to_h[:attachments]).to eq([expected_attachment])
  end

  it 'forwards the methods unknown to the section slots to the block receiver' do
    expect(notifier.section_message.to_h[:blocks]).to eq([expected_section])
  end

  it 'forwards the methods unknown to the builders nested in a block taking the builder' do
    expect(notifier.builder_section_message.to_h[:blocks]).to eq([expected_section])
  end

  it 'answers to the methods of the block receiver' do
    expect(notifier.responding_message.to_h[:blocks]).to eq([expected_header])
  end

  it 'prefers the builder methods to the receiver methods of the same name' do
    expect(notifier.divider_message.to_h[:blocks]).to eq([{ type: 'divider' }])
  end

  it 'raises when neither the builder nor the receiver knows the method' do
    expect { notifier.unknown_message }.to raise_error(NameError, /unknown/)
  end

  it 'keeps forwarding after a nested evaluation on the same builder' do
    expect(notifier.appended_message.to_h[:blocks].map { |block| block[:text][:text] }).to eq(%w[Deploy production])
  end

  it 'stops forwarding once the block is evaluated' do
    message = notifier.section_message

    expect { message.__send__(:title) }.to raise_error(NoMethodError, /title/)
  end

  context 'with a BasicObject receiver' do
    let(:notifier_class) do
      Class.new(BasicObject) do
        def header_message
          SlackBuilder.message { header 'Deploy' }
        end
      end
    end

    it 'evaluates the builder methods' do
      expect(notifier.header_message.to_h[:blocks]).to eq([expected_header])
    end
  end
end
