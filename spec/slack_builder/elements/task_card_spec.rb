# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::TaskCard do
  subject(:element) { described_class.new('search_logs', title: 'Search the deploy logs', status: :complete, &blocks) }

  let(:blocks) { nil }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        type: 'task_card',
        task_id: 'search_logs',
        title: 'Search the deploy logs',
        status: 'complete',
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with details' do
      let(:blocks) do
        proc do
          details do
            section { text 'Searched 3 services' }
          end
        end
      end

      let(:expected_details) do
        {
          type: 'rich_text',
          elements: [
            {
              type: 'rich_text_section',
              elements: [{ type: 'text', text: 'Searched 3 services' }],
            },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes.merge(details: expected_details)) }
    end

    context 'with a block_id on the details' do
      let(:blocks) do
        proc do
          details block_id: 'details-1' do
            section { text 'Searched 3 services' }
          end
        end
      end

      it { is_expected.to include(details: include(block_id: 'details-1')) }
    end

    context 'with an output' do
      let(:blocks) do
        proc do
          output do
            section { text 'No errors found', bold: true }
          end
        end
      end

      let(:expected_output) do
        {
          type: 'rich_text',
          elements: [
            {
              type: 'rich_text_section',
              elements: [{ type: 'text', text: 'No errors found', style: { bold: true } }],
            },
          ],
        }
      end

      it { is_expected.to eq(expected_attributes.merge(output: expected_output)) }
    end

    context 'with sources' do
      let(:blocks) do
        proc do
          sources do
            url 'https://example.com/logs', text: 'Deploy logs'
            url 'https://example.com/runbook', text: 'Runbook'
          end
        end
      end

      let(:expected_sources) do
        [
          { type: 'url', url: 'https://example.com/logs', text: 'Deploy logs' },
          { type: 'url', url: 'https://example.com/runbook', text: 'Runbook' },
        ]
      end

      it { is_expected.to eq(expected_attributes.merge(sources: expected_sources)) }
    end

    context 'with an icon, hide_title and a block_id' do
      let(:element) do
        described_class.new('search_logs', title: 'Search the deploy logs', status: :complete, icon: :bug, hide_title: true, block_id: 'task-1')
      end

      let(:expected_extra_attributes) do
        {
          icon: { type: 'icon', name: 'bug' },
          hide_title: true,
          block_id: 'task-1',
        }
      end

      it { is_expected.to eq(expected_attributes.merge(expected_extra_attributes)) }
    end

    context 'when the field methods are called without arguments or a block' do
      let(:blocks) do
        proc do
          details
          output
          sources
        end
      end

      it { is_expected.to eq(expected_attributes) }
    end

    context 'when details and output are called with a block_id and without a block' do
      let(:blocks) do
        proc do
          details block_id: 'details-1'
          output block_id: 'output-1'
        end
      end

      let(:expected_empty_fields) do
        {
          details: { type: 'rich_text', block_id: 'details-1', elements: [] },
          output: { type: 'rich_text', block_id: 'output-1', elements: [] },
        }
      end

      it { is_expected.to eq(expected_attributes.merge(expected_empty_fields)) }
    end
  end

  describe '.new' do
    context 'with two details blocks' do
      let(:blocks) do
        proc do
          details { section { text 'Searched 3 services' } }
          details { section { text 'Searched 4 services' } }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Task card details are already set') }
    end

    context 'with two output blocks' do
      let(:blocks) do
        proc do
          output { section { text 'No errors found' } }
          output { section { text 'One error found' } }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Task card output is already set') }
    end

    context 'with two sources blocks' do
      let(:blocks) do
        proc do
          sources { url 'https://example.com/logs', text: 'Deploy logs' }
          sources { url 'https://example.com/runbook', text: 'Runbook' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Task card sources are already set') }
    end

    context 'when sources is called with a string' do
      let(:blocks) do
        proc do
          sources 'https://example.com/logs'
        end
      end

      it { expect { element }.to raise_error(ArgumentError, 'wrong number of arguments (given 1, expected 0)') }
    end
  end

  include_examples 'serializable element'
end
