# frozen_string_literal: true

RSpec.shared_context 'with all blocks' do
  let(:blocks) do
    proc do
      header 'Hello world :wave:'
      divider
      # rubocop:disable RSpec/EmptyExampleGroup, RSpec/MissingExampleGroupArgument, RSpec/EmptyLineAfterExampleGroup
      context do
        mrkdwn '*`Hello`* <https://example.com|world> :wave:'
        image 'https://via.placeholder.com/100x100', alt_text: 'Blob'
        mrkdwn '*`Hello`* <https://example.com|world> :wave:', verbatim: true
      end
      # rubocop:enable RSpec/EmptyExampleGroup, RSpec/MissingExampleGroupArgument, RSpec/EmptyLineAfterExampleGroup
      image 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo' do
        title 'Blob :ok_hand:', emoji: false
      end
      divider
      section '*`Hello`* <https://example.com|world> :wave:' do
        fields do
          mrkdwn '*Priority*'
          mrkdwn '*Critical*'
          plain_text 'High :collision:'
          plain_text '¯\\_(ツ)_/¯', emoji: false
        end
        accessory do
          image 'https://media.giphy.com/media/cYNjbM2MvPzM8raKvh/giphy.gif', alt_text: 'Bar'
        end
      end
      section do
        text do
          plain_text 'Hello world :wave:'
        end
        accessory do
          button 'Click me :bomb:', url: 'https://github.com/cyb-/slack-builder'
        end
      end
      video 'https://www.youtube.com/watch?v=PdaAHMztNVE', thumbnail_url: 'https://media.giphy.com/media/cYNjbM2MvPzM8raKvh/giphy.gif', alt_text: 'Foo', title: 'Bar :ok_hand:'
      divider
      rich_text do
        section do
          text 'Hello', bold: true, code: true
          link 'world', url: 'https://example.com'
          emoji :wave
        end
        quote do
          text 'Woopsie'
          broadcast :channel
          color '#666'
        end
        list :bullet do
          section do
            usergroup 'SLACK_USERGROUP_ID', client_highlight: true, highlight: true, italic: true
          end
          section do
            channel 'SLACK_CHANNEL_ID', client_highlight: true, bold: true, strike: true
            date 42, format: '{day_divider_pretty}', url: 'https://example.com'
          end
        end
        list :ordered, indent: 1 do
          section do
            text 'Hello'
          end
          section do
            text 'world'
          end
        end
        list :bullet do
          section do
            emoji :trollface
          end
        end
        preformatted language: :ruby do
          text 'Hello', italic: true
          link 'world', url: 'https://example.com', bold: true
        end
      end
      divider
      actions do
        button 'Click me :bomb:', url: 'https://github.com/cyb-/slack-builder', style: :danger
      end
      rich_text do
        section do
          text 'Shipped', underline: true, highlight: true
          broadcast :here, bold: true
          date 1_712_345_678, format: '{time}', code: true
        end
      end
      rich_text do
        section do
          user 'SLACK_USER_ID', from_llm: true
          channel 'SLACK_CHANNEL_ID', tab_id: 'SLACK_TAB_ID'
          link 'Help', url: 'https://slack.com/help', is_slack_url: true, truncated: true
          date 1_712_345_678, format: '{time}', timezone: 'America/New_York'
          emoji :wave, unicode: '1f44b'
        end
      end
      actions do
        button 'Approve', action_id: 'approve', value: '42', style: :primary do
          confirm 'Deploy to production?', confirm: 'Deploy', deny: 'Cancel' do
            text { mrkdwn '*Production* will be updated.' }
          end
        end
        button 'Roll back', action_id: 'rollback', value: '42', style: :danger,
                            disabled: true, disabled_reason: 'Nothing to roll back' do
          confirm 'Roll back the deploy?', confirm: 'Roll back', deny: 'Cancel', style: :danger do
            text { plain_text 'This cannot be undone.' }
          end
        end
      end
      rich_text do
        section do
          tag 'Deployed', color: :green, bold: true
          team 'T0123ABC'
          message_mention 'C0123ABC', message_ts: '1712345678.000100', text: 'the release thread'
          attachment_mention 'https://example.com/tasks/42', text: 'Task #42', app_id: 'A0123ABC'
        end
      end
      container 'Deploy #42', width: :wide, is_collapsible: true do
        subtitle { mrkdwn '*production*' }
        icon 'https://example.com/logo.png', alt_text: 'App logo'
        header 'Summary', level: 2
        section 'All checks passed :white_check_mark:', expand: true
        actions do
          button 'Open', url: 'https://example.com/deploys/42'
        end
      end
      container do
        rich_text_title do
          section { text 'Checks' }
        end
        subtitle { plain_text 'All green' }
        divider
      end
      markdown "## Summary\n\n**3** deploys today, see [the dashboard](https://example.com)"
      task_card 'search_logs', title: 'Search the deploy logs', status: :complete, icon: :bug do
        details do
          section { text 'Searched 3 services' }
        end
        output do
          section { text 'No errors found', bold: true }
        end
        sources do
          url 'https://example.com/logs', text: 'Deploy logs'
        end
      end
      plan 'Investigating the failed deploy' do
        task 'search_logs', title: 'Search the logs', status: :complete do
          output do
            section { text 'Timeout on api' }
          end
        end
        task 'rollback', title: 'Roll back api', status: :in_progress
      end
      context_actions do
        feedback_buttons action_id: 'answer_feedback' do
          positive_button 'Good answer', value: 'positive'
          negative_button 'Bad answer', value: 'negative', accessibility_label: 'Report a bad answer'
        end
        icon_button 'Delete', icon: :trash, action_id: 'delete', value: '42', visible_to_user_ids: ['U0123ABC'] do
          confirm 'Delete this answer?', text: 'It will disappear for everyone.', confirm: 'Delete', deny: 'Cancel'
        end
      end
      image alt_text: 'Deploy pipeline diagram', title: 'Deploy pipeline' do
        slack_file_url 'https://files.slack.com/files-pri/T0123456-F0123456/deploy-pipeline.png'
      end
      image alt_text: 'Office floor plan' do
        slack_file_id 'F9876543210'
      end
      section '*Brand kit*' do
        accessory do
          image alt_text: 'Borant logo' do
            slack_file_id 'F0123456789'
          end
        end
      end
      section '*Style guide*' do
        accessory do
          image alt_text: 'Borant wordmark' do
            slack_file_url 'https://files.slack.com/files-pri/T0123456-F0123456/wordmark.png'
          end
        end
      end
      image alt_text: 'Release banner' do
        image_url 'https://example.com/release-banner.png'
      end
      section '*Release notes*' do
        accessory do
          image alt_text: 'Release icon' do
            image_url 'https://example.com/release-icon.png'
          end
        end
      end
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: 'Hello world :wave:',
          emoji: true,
        },
      },
      { type: 'divider' },
      {
        type: 'context',
        elements: [
          {
            type: 'mrkdwn',
            text: '*`Hello`* <https://example.com|world> :wave:',
            verbatim: false,
          },
          {
            type: 'image',
            image_url: 'https://via.placeholder.com/100x100',
            alt_text: 'Blob',
          },
          {
            type: 'mrkdwn',
            text: '*`Hello`* <https://example.com|world> :wave:',
            verbatim: true,
          },
        ],
      },
      {
        type: 'image',
        image_url: 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif',
        alt_text: 'Foo',
        title: {
          type: 'plain_text',
          text: 'Blob :ok_hand:',
          emoji: false,
        },
      },
      { type: 'divider' },
      {
        type: 'section',
        text: {
          type: 'mrkdwn',
          text: '*`Hello`* <https://example.com|world> :wave:',
          verbatim: false,
        },
        fields: [
          {
            type: 'mrkdwn',
            text: '*Priority*',
            verbatim: false,
          },
          {
            type: 'mrkdwn',
            text: '*Critical*',
            verbatim: false,
          },
          {
            type: 'plain_text',
            text: 'High :collision:',
            emoji: true,
          },
          {
            type: 'plain_text',
            text: '¯\\_(ツ)_/¯',
            emoji: false,
          },
        ],
        accessory: {
          type: 'image',
          image_url: 'https://media.giphy.com/media/cYNjbM2MvPzM8raKvh/giphy.gif',
          alt_text: 'Bar',
        },
      },
      {
        type: 'section',
        text: {
          type: 'plain_text',
          text: 'Hello world :wave:',
          emoji: true,
        },
        accessory: {
          type: 'button',
          text: {
            type: 'plain_text',
            text: 'Click me :bomb:',
            emoji: true,
          },
          url: 'https://github.com/cyb-/slack-builder',
        },
      },
      {
        type: 'video',
        video_url: 'https://www.youtube.com/watch?v=PdaAHMztNVE',
        thumbnail_url: 'https://media.giphy.com/media/cYNjbM2MvPzM8raKvh/giphy.gif',
        alt_text: 'Foo',
        title: {
          type: 'plain_text',
          text: 'Bar :ok_hand:',
          emoji: true,
        },
      },
      { type: 'divider' },
      {
        type: 'rich_text',
        elements: [
          {
            type: 'rich_text_section',
            elements: [
              {
                type: 'text',
                text: 'Hello',
                style: {
                  bold: true,
                  code: true,
                },
              },
              {
                type: 'link',
                text: 'world',
                url: 'https://example.com',
                unsafe: false,
              },
              {
                type: 'emoji',
                name: 'wave',
              },
            ],
          },
          {
            type: 'rich_text_quote',
            elements: [
              {
                type: 'text',
                text: 'Woopsie',
              },
              {
                type: 'broadcast',
                range: 'channel',
              },
              {
                type: 'color',
                value: '#666',
              },
            ],
          },
          {
            type: 'rich_text_list',
            style: 'bullet',
            elements: [
              {
                type: 'rich_text_section',
                elements: [
                  {
                    type: 'usergroup',
                    usergroup_id: 'SLACK_USERGROUP_ID',
                    style: {
                      italic: true,
                      highlight: true,
                      client_highlight: true,
                    },
                  },
                ],
              },
              {
                type: 'rich_text_section',
                elements: [
                  {
                    type: 'channel',
                    channel_id: 'SLACK_CHANNEL_ID',
                    style: {
                      bold: true,
                      strike: true,
                      client_highlight: true,
                    },
                  },
                  {
                    type: 'date',
                    timestamp: 42,
                    format: '{day_divider_pretty}',
                    url: 'https://example.com',
                  },
                ],
              },
            ],
          },
          {
            type: 'rich_text_list',
            style: 'ordered',
            indent: 1,
            elements: [
              {
                type: 'rich_text_section',
                elements: [
                  {
                    type: 'text',
                    text: 'Hello',
                  },
                ],
              },
              {
                type: 'rich_text_section',
                elements: [
                  {
                    type: 'text',
                    text: 'world',
                  },
                ],
              },
            ],
          },
          {
            type: 'rich_text_list',
            style: 'bullet',
            elements: [
              {
                type: 'rich_text_section',
                elements: [
                  {
                    type: 'emoji',
                    name: 'trollface',
                  },
                ],
              },
            ],
          },
          {
            type: 'rich_text_preformatted',
            elements: [
              {
                type: 'text',
                text: 'Hello',
                style: {
                  italic: true,
                },
              },
              {
                type: 'link',
                text: 'world',
                url: 'https://example.com',
                unsafe: false,
                style: {
                  bold: true,
                },
              },
            ],
            language: 'ruby',
          },
        ],
      },
      { type: 'divider' },
      {
        type: 'actions',
        elements: [
          {
            type: 'button',
            text: {
              type: 'plain_text',
              text: 'Click me :bomb:',
              emoji: true,
            },
            url: 'https://github.com/cyb-/slack-builder',
            style: 'danger',
          },
        ],
      },
      {
        type: 'rich_text',
        elements: [
          {
            type: 'rich_text_section',
            elements: [
              { type: 'text', text: 'Shipped', style: { underline: true, highlight: true } },
              { type: 'broadcast', range: 'here', style: { bold: true } },
              { type: 'date', timestamp: 1_712_345_678, format: '{time}', style: { code: true } },
            ],
          },
        ],
      },
      {
        type: 'rich_text',
        elements: [
          {
            type: 'rich_text_section',
            elements: [
              { type: 'user', user_id: 'SLACK_USER_ID', from_llm: true },
              { type: 'channel', channel_id: 'SLACK_CHANNEL_ID', tab_id: 'SLACK_TAB_ID' },
              { type: 'link', text: 'Help', url: 'https://slack.com/help', unsafe: false, is_slack_url: true, truncated: true },
              { type: 'date', timestamp: 1_712_345_678, format: '{time}', timezone: 'America/New_York' },
              { type: 'emoji', name: 'wave', unicode: '1f44b' },
            ],
          },
        ],
      },
      {
        type: 'actions',
        elements: [
          {
            type: 'button',
            text: { type: 'plain_text', text: 'Approve', emoji: true },
            action_id: 'approve',
            value: '42',
            style: 'primary',
            confirm: {
              title: { type: 'plain_text', text: 'Deploy to production?', emoji: true },
              text: { type: 'mrkdwn', text: '*Production* will be updated.', verbatim: false },
              confirm: { type: 'plain_text', text: 'Deploy', emoji: true },
              deny: { type: 'plain_text', text: 'Cancel', emoji: true },
            },
          },
          {
            type: 'button',
            text: { type: 'plain_text', text: 'Roll back', emoji: true },
            action_id: 'rollback',
            value: '42',
            style: 'danger',
            disabled: true,
            disabled_reason: { type: 'plain_text', text: 'Nothing to roll back', emoji: true },
            confirm: {
              title: { type: 'plain_text', text: 'Roll back the deploy?', emoji: true },
              text: { type: 'plain_text', text: 'This cannot be undone.', emoji: true },
              confirm: { type: 'plain_text', text: 'Roll back', emoji: true },
              deny: { type: 'plain_text', text: 'Cancel', emoji: true },
              style: 'danger',
            },
          },
        ],
      },
      {
        type: 'rich_text',
        elements: [
          {
            type: 'rich_text_section',
            elements: [
              { type: 'tag', text: 'Deployed', color: 'green', style: { bold: true } },
              { type: 'team', team_id: 'T0123ABC' },
              { type: 'message_mention', channel_id: 'C0123ABC', message_ts: '1712345678.000100', text: 'the release thread' },
              { type: 'attachment_mention', url: 'https://example.com/tasks/42', text: 'Task #42', app_id: 'A0123ABC' },
            ],
          },
        ],
      },
      {
        type: 'container',
        title: { type: 'plain_text', text: 'Deploy #42', emoji: true },
        subtitle: { type: 'mrkdwn', text: '*production*', verbatim: false },
        width: 'wide',
        is_collapsible: true,
        icon: { type: 'image', image_url: 'https://example.com/logo.png', alt_text: 'App logo' },
        child_blocks: [
          { type: 'header', text: { type: 'plain_text', text: 'Summary', emoji: true }, level: 2 },
          { type: 'section', text: { type: 'mrkdwn', text: 'All checks passed :white_check_mark:', verbatim: false }, expand: true },
          {
            type: 'actions',
            elements: [
              { type: 'button', text: { type: 'plain_text', text: 'Open', emoji: true }, url: 'https://example.com/deploys/42' },
            ],
          },
        ],
      },
      {
        type: 'container',
        rich_text_title: {
          type: 'rich_text',
          elements: [
            { type: 'rich_text_section', elements: [{ type: 'text', text: 'Checks' }] },
          ],
        },
        subtitle: { type: 'plain_text', text: 'All green', emoji: true },
        child_blocks: [{ type: 'divider' }],
      },
      {
        type: 'markdown',
        text: "## Summary\n\n**3** deploys today, see [the dashboard](https://example.com)",
      },
      {
        type: 'task_card',
        task_id: 'search_logs',
        title: 'Search the deploy logs',
        status: 'complete',
        details: {
          type: 'rich_text',
          elements: [
            { type: 'rich_text_section', elements: [{ type: 'text', text: 'Searched 3 services' }] },
          ],
        },
        output: {
          type: 'rich_text',
          elements: [
            { type: 'rich_text_section', elements: [{ type: 'text', text: 'No errors found', style: { bold: true } }] },
          ],
        },
        sources: [
          { type: 'url', url: 'https://example.com/logs', text: 'Deploy logs' },
        ],
        icon: { type: 'icon', name: 'bug' },
      },
      {
        type: 'plan',
        title: 'Investigating the failed deploy',
        tasks: [
          {
            task_id: 'search_logs',
            title: 'Search the logs',
            status: 'complete',
            output: {
              type: 'rich_text',
              elements: [
                { type: 'rich_text_section', elements: [{ type: 'text', text: 'Timeout on api' }] },
              ],
            },
          },
          { task_id: 'rollback', title: 'Roll back api', status: 'in_progress' },
        ],
      },
      {
        type: 'context_actions',
        elements: [
          {
            type: 'feedback_buttons',
            action_id: 'answer_feedback',
            positive_button: {
              text: { type: 'plain_text', text: 'Good answer', emoji: true },
              value: 'positive',
            },
            negative_button: {
              text: { type: 'plain_text', text: 'Bad answer', emoji: true },
              value: 'negative',
              accessibility_label: 'Report a bad answer',
            },
          },
          {
            type: 'icon_button',
            icon: 'trash',
            text: { type: 'plain_text', text: 'Delete', emoji: true },
            action_id: 'delete',
            value: '42',
            visible_to_user_ids: ['U0123ABC'],
            confirm: {
              title: { type: 'plain_text', text: 'Delete this answer?', emoji: true },
              text: { type: 'mrkdwn', text: 'It will disappear for everyone.', verbatim: false },
              confirm: { type: 'plain_text', text: 'Delete', emoji: true },
              deny: { type: 'plain_text', text: 'Cancel', emoji: true },
            },
          },
        ],
      },
      {
        type: 'image',
        slack_file: { url: 'https://files.slack.com/files-pri/T0123456-F0123456/deploy-pipeline.png' },
        alt_text: 'Deploy pipeline diagram',
        title: { type: 'plain_text', text: 'Deploy pipeline', emoji: true },
      },
      {
        type: 'image',
        slack_file: { id: 'F9876543210' },
        alt_text: 'Office floor plan',
      },
      {
        type: 'section',
        text: { type: 'mrkdwn', text: '*Brand kit*', verbatim: false },
        accessory: {
          type: 'image',
          slack_file: { id: 'F0123456789' },
          alt_text: 'Borant logo',
        },
      },
      {
        type: 'section',
        text: { type: 'mrkdwn', text: '*Style guide*', verbatim: false },
        accessory: {
          type: 'image',
          slack_file: { url: 'https://files.slack.com/files-pri/T0123456-F0123456/wordmark.png' },
          alt_text: 'Borant wordmark',
        },
      },
      {
        type: 'image',
        image_url: 'https://example.com/release-banner.png',
        alt_text: 'Release banner',
      },
      {
        type: 'section',
        text: { type: 'mrkdwn', text: '*Release notes*', verbatim: false },
        accessory: {
          type: 'image',
          image_url: 'https://example.com/release-icon.png',
          alt_text: 'Release icon',
        },
      },
    ]
  end
end
