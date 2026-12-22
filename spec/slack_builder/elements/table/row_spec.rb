# frozen_string_literal: true

require 'spec_helper'
require 'slack_builder/elements/table'

RSpec.describe SlackBuilder::Elements::Table::Row do
  subject(:element) { described_class.new(&blocks) }

  let(:blocks) do
    proc do
      raw_text 'slack_builder'
      raw_number 1234, text: '1,234'
      rich_text do
        section do
          link 'slack_builder', url: 'https://github.com/cyb-/slack-builder'
        end
      end
    end
  end

  let(:expected_blocks) do
    [
      { type: 'raw_text', text: 'slack_builder' },
      { type: 'raw_number', value: 1234, text: '1,234' },
      {
        type: 'rich_text',
        elements: [
          {
            type: 'rich_text_section',
            elements: [
              { type: 'link', text: 'slack_builder', url: 'https://github.com/cyb-/slack-builder', unsafe: false },
            ],
          },
        ],
      },
    ]
  end

  include_examples 'collection element'

  context 'with a rich_text cell without a block' do
    let(:blocks) do
      proc do
        rich_text
      end
    end

    it { expect(element.to_a).to be_empty }
  end
end
