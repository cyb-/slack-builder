# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Configuration do
  describe '#evaluator' do
    subject { described_class.new.evaluator }

    it { is_expected.to eq(SlackBuilder::Evaluator::InstanceExec) }
  end
end
