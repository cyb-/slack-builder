# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Evaluator do
  describe '.call' do
    let(:dsl) { Object.new }
    let(:block) { proc {} }
    let(:calls) { [] }

    around do |example|
      evaluator = SlackBuilder.configuration.evaluator
      example.run
    ensure
      SlackBuilder.configure { |config| config.evaluator = evaluator }
    end

    before do
      SlackBuilder.configure { |config| config.evaluator = ->(dsl, &blk) { calls << [dsl, blk] } }
    end

    it 'passes the DSL object and its block to the configured evaluator' do
      expect { described_class.call(dsl, &block) }.to change { calls }.from([]).to([[dsl, block]])
    end
  end
end
