# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder do
  it 'has a version number' do
    expect(SlackBuilder::VERSION).not_to be_nil
  end

  it 'builds an attachment' do
    expect(described_class.attachment).to be_a(SlackBuilder::Attachment)
  end

  it 'builds a Slack message' do
    expect(described_class.message).to be_a(SlackBuilder::Message)
  end

  describe '.configure' do
    around do |example|
      evaluator = described_class.configuration.evaluator
      example.run
    ensure
      described_class.configure { |config| config.evaluator = evaluator }
    end

    it 'yields the configuration' do
      expect { |block| described_class.configure(&block) }.to yield_with_args(described_class.configuration)
    end

    context 'with a custom evaluator' do
      subject(:message) do
        described_class.message do
          section do
            text { mrkdwn 'Hello' }
            fields { plain_text 'world' }
            accessory { button 'Click me', url: 'https://example.com' }
          end
          attachment do
            rich_text do
              section { text 'Woopsie' }
            end
          end
        end
      end

      let(:evaluated) { [] }

      let(:expected_evaluated) do
        [
          SlackBuilder::Message,
          SlackBuilder::Elements::Section,
          SlackBuilder::Elements::Section::Text,
          SlackBuilder::Elements::Section::Fields,
          SlackBuilder::Elements::Section::Accessory,
          SlackBuilder::Attachment,
          SlackBuilder::Elements::RichText,
          SlackBuilder::Elements::RichText::Section,
        ]
      end

      before do
        described_class.configure do |config|
          config.evaluator = lambda do |dsl, &blk|
            evaluated << dsl.class
            dsl.instance_exec(&blk)
          end
        end
      end

      it 'evaluates every DSL block through it' do
        expect { message }.to change { evaluated }.from([]).to(expected_evaluated)
      end

      it 'skips the blocks taking a parameter' do
        expect { described_class.message { |message| message.section { text { mrkdwn 'Hello' } } } }
          .to change { evaluated }.from([]).to([SlackBuilder::Elements::Section, SlackBuilder::Elements::Section::Text])
      end
    end

    context 'with an evaluator calling the public methods only' do
      subject { described_class.message(&blocks).to_h[:blocks] }

      include_context 'with all blocks'

      let(:public_proxy) do
        Class.new(BasicObject) do
          def initialize(dsl)
            @dsl = dsl
          end

          def method_missing(name, ...)
            @dsl.public_send(name, ...)
          end

          def respond_to_missing?(name, include_private = false)
            @dsl.respond_to?(name, include_private)
          end
        end
      end

      before do
        described_class.configure do |config|
          config.evaluator = ->(dsl, &blk) { public_proxy.new(dsl).instance_exec(&blk) }
        end
      end

      it { is_expected.to eq(expected_blocks) }
    end
  end
end
