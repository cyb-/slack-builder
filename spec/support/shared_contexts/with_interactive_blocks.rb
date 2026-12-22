# frozen_string_literal: true

RSpec.shared_context 'with interactive blocks' do
  let(:blocks) do
    proc do
      button 'Hello world', url: 'https://example.com'
      button 'Roll back', action_id: 'rollback', value: '42', style: :danger do
        confirm 'Roll back the deploy?', text: 'This *cannot* be undone.', confirm: 'Roll back', deny: 'Cancel', style: :danger
      end
    end
  end

  let(:expected_blocks) do
    [
      {
        type: 'button',
        text: {
          type: 'plain_text',
          text: 'Hello world',
          emoji: true,
        },
        url: 'https://example.com',
      },
      {
        type: 'button',
        text: {
          type: 'plain_text',
          text: 'Roll back',
          emoji: true,
        },
        style: 'danger',
        action_id: 'rollback',
        value: '42',
        confirm: {
          title: {
            type: 'plain_text',
            text: 'Roll back the deploy?',
            emoji: true,
          },
          text: {
            type: 'mrkdwn',
            text: 'This *cannot* be undone.',
            verbatim: false,
          },
          confirm: {
            type: 'plain_text',
            text: 'Roll back',
            emoji: true,
          },
          deny: {
            type: 'plain_text',
            text: 'Cancel',
            emoji: true,
          },
          style: 'danger',
        },
      },
    ]
  end
end
