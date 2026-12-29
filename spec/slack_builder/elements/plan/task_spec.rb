# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SlackBuilder::Elements::Plan::Task do
  subject(:element) { described_class.new('search_logs', title: 'Search the logs', status: :complete, &blocks) }

  let(:blocks) { nil }

  describe '#to_h' do
    subject { element.to_h }

    let(:expected_attributes) do
      {
        task_id: 'search_logs',
        title: 'Search the logs',
        status: 'complete',
      }
    end

    it { is_expected.to eq(expected_attributes) }

    context 'with every task card field' do
      let(:element) do
        described_class.new('search_logs', title: 'Search the logs', status: :complete, icon: :bug, hide_title: true, block_id: 'task-1') do
          details do
            section { text 'Searched 3 services' }
          end
          output do
            section { text 'Timeout on api' }
          end
          sources do
            url 'https://example.com/logs', text: 'Deploy logs'
          end
        end
      end

      let(:expected_extra_attributes) do
        {
          block_id: 'task-1',
          details: {
            type: 'rich_text',
            elements: [
              {
                type: 'rich_text_section',
                elements: [{ type: 'text', text: 'Searched 3 services' }],
              },
            ],
          },
          output: {
            type: 'rich_text',
            elements: [
              {
                type: 'rich_text_section',
                elements: [{ type: 'text', text: 'Timeout on api' }],
              },
            ],
          },
          sources: [
            { type: 'url', url: 'https://example.com/logs', text: 'Deploy logs' },
          ],
          icon: { type: 'icon', name: 'bug' },
          hide_title: true,
        }
      end

      it { is_expected.to eq(expected_attributes.merge(expected_extra_attributes)) }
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

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Plan task details are already set') }
    end

    context 'with two output blocks' do
      let(:blocks) do
        proc do
          output { section { text 'Timeout on api' } }
          output { section { text 'No errors found' } }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Plan task output is already set') }
    end

    context 'with two sources blocks' do
      let(:blocks) do
        proc do
          sources { url 'https://example.com/logs', text: 'Deploy logs' }
          sources { url 'https://example.com/runbook', text: 'Runbook' }
        end
      end

      it { expect { element }.to raise_error(SlackBuilder::Error, 'Plan task sources are already set') }
    end
  end

  include_examples 'serializable element'
end
