# frozen_string_literal: true

require 'spec_helper'
require 'slack_builder/elements/table'

RSpec.describe SlackBuilder::Elements::Table do
  subject(:element) { described_class.new(&blocks) }

  let(:blocks) do
    proc do
      row do
        rich_text do
          section do
            link 'slack_builder', url: 'https://github.com/cyb-/slack-builder'
          end
        end
        raw_number 1234, text: '1,234'
      end
    end
  end

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'table',
        rows: [
          [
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
            { type: 'raw_number', value: 1234, text: '1,234' },
          ],
        ],
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with a block_id' do
      let(:element) { described_class.new(block_id: 'repositories', &blocks) }

      it { is_expected.to eq(expected_attributes.merge(block_id: 'repositories')) }
    end

    context 'with an empty block' do
      let(:blocks) { proc {} }

      it { is_expected.to eq(type: 'table', rows: []) }
    end
  end

  include_examples 'serializable element'
end
