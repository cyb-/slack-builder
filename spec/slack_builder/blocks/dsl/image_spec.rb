# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::Image do
  subject { appendable.to_a }

  include_context 'with an appendable'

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

  context 'with a slack_file_id' do
    let(:blocks) do
      proc do
        image alt_text: 'Foo' do
          slack_file_id 'F0123456789'
        end
      end
    end

    let(:expected_blocks) do
      [
        {
          type: 'image',
          slack_file: {
            id: 'F0123456789',
          },
          alt_text: 'Foo',
        },
      ]
    end

    it { is_expected.to eq(expected_blocks) }
  end
end
