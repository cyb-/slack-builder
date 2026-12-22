# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::Image do
  subject { collection.to_a }

  include_context 'with block collection'

  let(:blocks) do
    proc do
      image 'https://example.com/image.png', alt_text: 'Foo'
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'image',
        image_url: 'https://example.com/image.png',
        alt_text: 'Foo',
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }
end
