## [Unreleased]

### Changes

#### `section`

- Allow to set the text with a `text` block holding a `mrkdwn` or `plain_text` element ([#1](https://github.com/cyb-/slack-builder/pull/1))

### Breaking changes

#### `section`

- Fields must now be declared in a `fields` block
- Raise an `ArgumentError` when the accessory is set more than once
- No longer respond to `to_a`, `to_ary`, `empty?`, `any?` and `append`

## [0.1.0] - 2024-08-03

- Initial release
