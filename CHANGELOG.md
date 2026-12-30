## [Unreleased]

### Breaking changes

- [#1](https://github.com/cyb-/slack-builder/pull/1): Make the `section` DSL follow its Block Kit structure
  - Declare the fields in a `fields` block
  - Set the accessory once: a second one raises an `ArgumentError`
  - Stop calling `to_a`, `to_ary`, `empty?`, `any?` and `append` on a `section`
- [#21](https://github.com/cyb-/slack-builder/pull/21): Stop converting messages, attachments and blocks to arrays
  - Remove their `to_a` and `to_ary`: `[payload].flatten`, `Array(payload)` and `puts payload` no longer drop the text and the attachments
  - Read the blocks with `payload.to_h[:blocks]`
- [#23](https://github.com/cyb-/slack-builder/pull/23): Pass the builder to the DSL blocks that take a parameter
  - Run the DSL blocks that take a parameter with their own `self`, even when they ignore it
- [#24](https://github.com/cyb-/slack-builder/pull/24): Restrict `preformatted` to the `text` and `link` elements, as Block Kit does
  - Stop calling `attachment_mention`, `broadcast`, `channel`, `color`, `date`, `emoji`, `message_mention`, `tag`, `team`, `user` and `usergroup` in a `preformatted`
- [#26](https://github.com/cyb-/slack-builder/pull/26): Accept `block_id` on blocks only, and `title` on the `image` block only
  - Raise an `ArgumentError` on `block_id` for block elements, text objects, rich text elements, and the `rich_text_section`, `rich_text_list`, `rich_text_preformatted` and `rich_text_quote` elements
  - Raise an `ArgumentError` on `title` and `emoji` for the image element of `context`, of the `section` accessory and of the `container` icon
- [#27](https://github.com/cyb-/slack-builder/pull/27): Move the `emoji` option of the `image` block to `title`, in the block passed to `image`
  - Raise an `ArgumentError` on `emoji` for the `image` block: write `title 'Logo', emoji: false` in its block instead

### Features

- [#1](https://github.com/cyb-/slack-builder/pull/1): Set the `section` text with a `text` block holding a `mrkdwn` or `plain_text` element
- [#2](https://github.com/cyb-/slack-builder/pull/2): Forward unknown DSL methods to the block receiver
  - Configure the evaluator with `SlackBuilder.configure`: `SlackBuilder::Evaluator::InstanceExec` keeps the previous behavior
  - Make every DSL method public, so that an evaluator can call them from outside the builder
- [#9](https://github.com/cyb-/slack-builder/pull/9): Complete the `button` element
  - Make `url` optional
  - Accept `value`, `agent_prompt`, `agent_prompt_display`, `visible_to_user_ids`, `disabled` and `disabled_reason`
  - Set a confirmation dialog with `confirm` in the button block
- [#10](https://github.com/cyb-/slack-builder/pull/10): Add the `markdown` block to messages and attachments
- [#11](https://github.com/cyb-/slack-builder/pull/11): Add the `task_card` block
  - Build the `details` and `output` rich text blocks in a `details` or `output` block
  - List the URL sources with `url` in a `sources` block
  - Set the Slack icon by name with `icon:`
- [#12](https://github.com/cyb-/slack-builder/pull/12): Add the `tag`, `team`, `message_mention` and `attachment_mention` rich text elements
- [#13](https://github.com/cyb-/slack-builder/pull/13): Add the `container` block
  - Set the title as first argument, or as a rich text block with `rich_text_title`
  - Set `subtitle` as a `mrkdwn` string or in a block, and `icon` in the container block
  - Declare the child blocks directly in the container block
- [#15](https://github.com/cyb-/slack-builder/pull/15): Add the `plan` block
  - Declare each task with `task`, which takes the fields of a `task_card` block
- [#16](https://github.com/cyb-/slack-builder/pull/16): Add the `context_actions` block
  - Declare the `feedback_buttons` element, with its `positive_button` and `negative_button`, in its block
  - Add the `icon_button` element, with a confirmation dialog set with `confirm` in its block
- [#20](https://github.com/cyb-/slack-builder/pull/20): Set a text with a string in its block, as a shortcut for a `mrkdwn` element
  - `text` in the `section` and `confirm` blocks
  - `subtitle` in the `container` block
- [#23](https://github.com/cyb-/slack-builder/pull/23): Pass the builder to the DSL blocks that take a parameter
  - Run these blocks with their own `self`, to reach the instance variables and the methods shadowed by the DSL
  - Keep evaluating the blocks without parameter with the configured evaluator
- [#27](https://github.com/cyb-/slack-builder/pull/27): Complete the `image` block and element
  - Make `image_url` optional
  - Set an image uploaded to Slack with `slack_file_url` or `slack_file_id`, in the block passed to `image` or to the container's `icon`
  - Set `image_url` in the block passed to `image` or to the container's `icon`, to choose between it and a Slack file in one place
  - Set the title of the `image` block with `title` in its block, with its `emoji` option

### Fixes

- [#6](https://github.com/cyb-/slack-builder/pull/6): Add the missing `style` properties to the rich text elements
  - Accept `underline` on `text`, `link`, `user`, `channel` and `usergroup`
  - Accept `highlight`, `client_highlight` and `unlink` on `text` and `link`
  - Accept a `style` object on `broadcast`, `color`, `emoji` and `date`, with `code` on `date`
- [#8](https://github.com/cyb-/slack-builder/pull/8): Add the missing fields to the rich text elements
  - Accept `from_llm` on `user`, `channel` and `link`
  - Accept `tab_id` on `channel`
  - Accept `is_slack_url` and `truncated` on `link`
  - Accept `timezone` on `date`
  - Accept `unicode` on `emoji`
- [#18](https://github.com/cyb-/slack-builder/pull/18): Serialize messages, attachments and elements to JSON with `to_json`, `JSON.generate` and `JSON.dump`
- [#19](https://github.com/cyb-/slack-builder/pull/19): Add the missing fields to the `header` and `section` blocks and to the `rich_text_preformatted` element
  - Accept `level` on `header`
  - Accept `expand` on `section`
  - Accept `language` on `rich_text_preformatted`

## [0.1.0] - 2024-08-15

- Initial release

[Unreleased]: https://github.com/cyb-/slack-builder/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/cyb-/slack-builder/releases/tag/v0.1.0
