# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Evaluator do
  describe '.call' do
    let(:dsl) { Object.new }
    let(:calls) { [] }
    let(:yielded) { [] }

    around do |example|
      evaluator = SlackBuilder.configuration.evaluator
      example.run
    ensure
      SlackBuilder.configure { |config| config.evaluator = evaluator }
    end

    before do
      SlackBuilder.configure { |config| config.evaluator = ->(dsl, &blk) { calls << [dsl, blk] } }
    end

    context 'with a block without parameter' do
      let(:block) { proc {} }

      it 'passes the DSL object and its block to the configured evaluator' do
        expect { described_class.call(dsl, &block) }.to change { calls }.from([]).to([[dsl, block]])
      end
    end

    context 'with a block taking an optional parameter' do
      let(:block) { proc { |_builder = nil| } }

      it 'passes the DSL object and its block to the configured evaluator' do
        expect { described_class.call(dsl, &block) }.to change { calls }.from([]).to([[dsl, block]])
      end
    end

    context 'with a block taking a parameter' do
      let(:block) { proc { |builder| yielded << [builder, self] } }

      it 'calls the block with the DSL object, keeping the self of the block' do
        expect { described_class.call(dsl, &block) }.to change { yielded }.from([]).to([[dsl, self]])
      end

      it 'does not call the configured evaluator' do
        expect { described_class.call(dsl, &block) }.not_to(change { calls })
      end
    end

    context 'with a block taking a splat' do
      let(:block) { proc { |*args| yielded << args } }

      it 'calls the block with the DSL object' do
        expect { described_class.call(dsl, &block) }.to change { yielded }.from([]).to([[dsl]])
      end
    end

    context 'with a lambda taking a parameter' do
      let(:block) { ->(builder) { yielded << builder } }

      it 'calls the lambda with the DSL object' do
        expect { described_class.call(dsl, &block) }.to change { yielded }.from([]).to([dsl])
      end
    end

    context 'with a symbol proc' do
      it 'calls the method on the DSL object' do
        expect { described_class.call(dsl, &:freeze) }.to change(dsl, :frozen?).from(false).to(true)
      end
    end

    context 'with DSL blocks taking the builder' do
      subject(:payload) { notifier_class.new.payload.to_h }

      let(:notifier_class) do
        Class.new do
          def initialize
            @title = 'Deploy'
          end

          def payload
            SlackBuilder.message do |message|
              message.header @title
              message.rich_text do |rich_text|
                rich_text.section do |section|
                  section.user user
                end
              end
            end
          end

          private

          def user
            'U0123ABC'
          end
        end
      end

      let(:expected_payload) do
        {
          blocks: [
            { type: 'header', text: { type: 'plain_text', text: 'Deploy', emoji: true } },
            {
              type: 'rich_text',
              elements: [
                {
                  type: 'rich_text_section',
                  elements: [
                    { type: 'user', user_id: 'U0123ABC' },
                  ],
                },
              ],
            },
          ],
        }
      end

      it 'reaches the instance variables and the shadowed methods of the caller' do
        expect(payload).to eq(expected_payload)
      end

      it 'does not call the configured evaluator' do
        expect { payload }.not_to(change { calls })
      end
    end
  end
end
