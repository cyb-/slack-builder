# frozen_string_literal: true

require 'spec_helper'
require 'slack_builder/elements/table'

RSpec.describe SlackBuilder::Elements::Table do
  subject(:element) { described_class.new(&blocks) }

  let(:blocks) do
    proc do
      column 'Repository', is_wrapped: true
      column align: :right do
        rich_text do
          section do
            emoji :star
            text ' Stars', bold: true
          end
        end
      end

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
            { type: 'raw_text', text: 'Repository' },
            {
              type: 'rich_text',
              elements: [
                {
                  type: 'rich_text_section',
                  elements: [
                    { type: 'emoji', name: 'star' },
                    { type: 'text', text: ' Stars', style: { bold: true } },
                  ],
                },
              ],
            },
          ],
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
        column_settings: [
          { is_wrapped: true },
          { align: 'right' },
        ],
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'when a row is declared before the columns' do
      let(:blocks) do
        proc do
          row { raw_text 'slack_builder' }
          column 'Repository'
        end
      end

      let(:expected_attributes) do
        {
          type: 'table',
          rows: [
            [{ type: 'raw_text', text: 'Repository' }],
            [{ type: 'raw_text', text: 'slack_builder' }],
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a setting on the second column only' do
      let(:blocks) do
        proc do
          column 'Repository'
          column 'Stars', align: :right
        end
      end

      let(:expected_attributes) do
        {
          type: 'table',
          rows: [
            [
              { type: 'raw_text', text: 'Repository' },
              { type: 'raw_text', text: 'Stars' },
            ],
          ],
          column_settings: [
            {},
            { align: 'right' },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with is_wrapped set to false' do
      let(:blocks) do
        proc do
          column 'Repository', is_wrapped: false
        end
      end

      let(:expected_attributes) do
        {
          type: 'table',
          rows: [
            [{ type: 'raw_text', text: 'Repository' }],
          ],
          column_settings: [
            { is_wrapped: false },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'without column settings' do
      let(:blocks) do
        proc do
          column 'Repository'
          column 'Stars'
        end
      end

      let(:expected_attributes) do
        {
          type: 'table',
          rows: [
            [
              { type: 'raw_text', text: 'Repository' },
              { type: 'raw_text', text: 'Stars' },
            ],
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'without columns' do
      let(:blocks) do
        proc do
          row { raw_text 'slack_builder' }
          row { raw_text 'rails' }
        end
      end

      let(:expected_attributes) do
        {
          type: 'table',
          rows: [
            [{ type: 'raw_text', text: 'slack_builder' }],
            [{ type: 'raw_text', text: 'rails' }],
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a raw_number header cell' do
      let(:blocks) do
        proc do
          column { raw_number 42, text: '42' }
        end
      end

      let(:expected_attributes) do
        {
          type: 'table',
          rows: [
            [{ type: 'raw_number', value: 42, text: '42' }],
          ],
        }
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'with a block_id' do
      let(:element) { described_class.new(block_id: 'repositories', &blocks) }

      it { is_expected.to eq(expected_attributes.merge(block_id: 'repositories')) }
    end

    context 'with an empty block' do
      let(:blocks) { proc {} }

      it { is_expected.to eq(type: 'table', rows: []) }
    end
  end

  describe '.new' do
    context 'with a column title and a header block' do
      let(:blocks) do
        proc do
          column 'Repository' do
            raw_text 'Repository'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Table column header is already set') }
    end

    context 'with two cells in a column header block' do
      let(:blocks) do
        proc do
          column do
            raw_text 'Repository'
            raw_text 'Stars'
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Table column accepts a single element') }
    end

    context 'without a column title or a header block' do
      let(:blocks) do
        proc do
          column align: :right
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Table column header is missing') }
    end

    context 'with a column header block adding no cell' do
      let(:blocks) do
        proc do
          column do
            rich_text
          end
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'Table column header is missing') }
    end
  end

  include_examples 'serializable element'
end
