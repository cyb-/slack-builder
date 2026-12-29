# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Error do
  it { is_expected.to be_a(ArgumentError) }
end
