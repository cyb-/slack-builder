# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Blocks::DSL::Video do
  subject { appendable.to_a }

  include_context 'with an appendable'

  let(:blocks) do
    proc do
      video 'https://example.com/video.mp4', thumbnail_url: 'https://example.com/thumbnail.png', alt_text: 'Foo', title: 'Bar'
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'video',
        video_url: 'https://example.com/video.mp4',
        thumbnail_url: 'https://example.com/thumbnail.png',
        alt_text: 'Foo',
        title: {
          type: 'plain_text',
          text: 'Bar',
          emoji: true,
        },
      },
    ]
  end

  it { is_expected.to eq(expected_blocks) }
end
