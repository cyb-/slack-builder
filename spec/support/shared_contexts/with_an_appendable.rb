# frozen_string_literal: true

RSpec.shared_context 'with an appendable' do
  let(:appendable) do
    block_module = described_class

    Class.new do
      include SlackBuilder::Base::Mixins::Appendable
      include block_module

      def to_a
        serialized_elements
      end
    end.new(&blocks)
  end
end
