# frozen_string_literal: true

RSpec.shared_context 'with block collection' do
  let(:collection) do
    block_module = described_class

    Class.new do
      include SlackBuilder::Elements::Base::Concerns::Collection
      include block_module

      def to_a
        serialized_elements
      end
    end.new(&blocks)
  end
end
