# SlackBuilder

[![Gem Version](https://badge.fury.io/rb/slack_builder.svg)](https://badge.fury.io/rb/slack_builder)
[![CircleCI](https://dl.circleci.com/status-badge/img/gh/cyb-/slack-builder/tree/main.svg?style=shield)](https://dl.circleci.com/status-badge/redirect/gh/cyb-/slack-builder/tree/main)

This gem aims to help generate [Slack](https://slack.com/) message payloads using [Block Kit](https://docs.slack.dev/reference/block-kit/blocks/) with a (kind of) comfortable Ruby DSL focused on readability ¯\\_(ツ)_/¯

### Available blocks

|    | Block type                                                                                          | Available fields                                                                                                                     |
|----|-----------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------|
| ✅ | [`actions`](https://docs.slack.dev/reference/block-kit/blocks/actions-block/)                       | `elements`                                                                                                                           |
| ❌ | [`card`](https://docs.slack.dev/reference/block-kit/blocks/card-block/)                             |                                                                                                                                      |
| ❌ | [`carousel`](https://docs.slack.dev/reference/block-kit/blocks/carousel-block/)                     |                                                                                                                                      |
| ✅ | [`container`](https://docs.slack.dev/reference/block-kit/blocks/container-block/)                   | `title`, `rich_text_title`, `subtitle`, `child_blocks`, `width`, `icon`, `is_collapsible`, `default_collapsed`, `has_header_divider` |
| ✅ | [`context`](https://docs.slack.dev/reference/block-kit/blocks/context-block/)                       | `elements`                                                                                                                           |
| ✅ | [`context_actions`](https://docs.slack.dev/reference/block-kit/blocks/context-actions-block/)       | `elements`                                                                                                                           |
| ❌ | [`data_table`](https://docs.slack.dev/reference/block-kit/blocks/data-table-block/)                 |                                                                                                                                      |
| ❌ | [`data_visualization`](https://docs.slack.dev/reference/block-kit/blocks/data-visualization-block/) |                                                                                                                                      |
| ✅ | [`divider`](https://docs.slack.dev/reference/block-kit/blocks/divider-block/)                       | *N/A*                                                                                                                                |
| ❌ | [`file`](https://docs.slack.dev/reference/block-kit/blocks/file-block/)                             |                                                                                                                                      |
| ✅ | [`header`](https://docs.slack.dev/reference/block-kit/blocks/header-block/)                         | `text`, `level`                                                                                                                      |
| 🏗️ | [`image`](https://docs.slack.dev/reference/block-kit/blocks/image-block/)                           | `image_url`, `alt_text`, `title`                                                                                                     |
| ❌ | [`input`](https://docs.slack.dev/reference/block-kit/blocks/input-block/)                           |                                                                                                                                      |
| ❌ | [`layout`](https://docs.slack.dev/reference/block-kit/blocks/layout-block/)                         |                                                                                                                                      |
| ✅ | [`markdown`](https://docs.slack.dev/reference/block-kit/blocks/markdown-block/)                     | `text`                                                                                                                               |
| ✅ | [`plan`](https://docs.slack.dev/reference/block-kit/blocks/plan-block/)                             | `title`, `tasks`                                                                                                                     |
| ❌ | [`question`](https://docs.slack.dev/reference/block-kit/blocks/question-block/)                     |                                                                                                                                      |
| ✅ | [`rich_text`](https://docs.slack.dev/reference/block-kit/blocks/rich-text-block/)                   | `elements`                                                                                                                           |
| ✅ | [`section`](https://docs.slack.dev/reference/block-kit/blocks/section-block/)                       | `text`, `fields`, `accessory`, `expand`                                                                                              |
| ❌ | [`table`](https://docs.slack.dev/reference/block-kit/blocks/table-block/)                           |                                                                                                                                      |
| ✅ | [`task_card`](https://docs.slack.dev/reference/block-kit/blocks/task-card-block/)                   | `task_id`, `title`, `status`, `details`, `output`, `sources`, `icon`, `hide_title`                                                   |
| 🏗️ | [`video`](https://docs.slack.dev/reference/block-kit/blocks/video-block/)                           | `video_url`, `thumbnail_url`, `alt_text`, `title`                                                                                    |

### Rich text blocks

|    | Block type                                                                                                            | Available fields                                  |
|----|-----------------------------------------------------------------------------------------------------------------------|---------------------------------------------------|
| ✅ | [`rich_text_section`](https://docs.slack.dev/reference/block-kit/block-elements/rich-text-section-element/)           | `elements`                                        |
| ✅ | [`rich_text_preformatted`](https://docs.slack.dev/reference/block-kit/block-elements/rich-text-preformatted-element/) | `elements`, `border`, `language`                  |
| ✅ | [`rich_text_quote`](https://docs.slack.dev/reference/block-kit/block-elements/rich-text-quote-element/)               | `elements`, `border`                              |
| ✅ | [`rich_text_list`](https://docs.slack.dev/reference/block-kit/block-elements/rich-text-list-element/)                 | `elements`, `style`, `indent`, `offset`, `border` |

### Rich text elements

|    | Element type                                                                                                        | Available fields                                                                                                                                                 |
|----|---------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ✅ | [`attachment_mention`](https://docs.slack.dev/reference/block-kit/block-elements/attachment-mention-element/)       | `url`, `text`, `app_id`, `entity_id`, `icon_url`, `channel_id`, `ts`, `full_size_preview_enabled`, `icon_name`, `reference_object_type`, `product_name`, `style` |
| ✅ | [`broadcast`](https://docs.slack.dev/reference/block-kit/block-elements/broadcast-element/)                         | `range`, `style`                                                                                                                                                 |
| ❌ | [`canvas`](https://docs.slack.dev/reference/block-kit/block-elements/canvas-element/)                               |                                                                                                                                                                  |
| ❌ | [`canvas_message_unfurl`](https://docs.slack.dev/reference/block-kit/block-elements/canvas-message-unfurl-element/) |                                                                                                                                                                  |
| ❌ | [`canvas_user_mention`](https://docs.slack.dev/reference/block-kit/block-elements/canvas-user-mention-element/)     |                                                                                                                                                                  |
| ✅ | [`channel`](https://docs.slack.dev/reference/block-kit/block-elements/channel-element/)                             | `channel_id`, `tab_id`, `style`, `from_llm`                                                                                                                      |
| ❌ | [`citation`](https://docs.slack.dev/reference/block-kit/block-elements/citation-element/)                           |                                                                                                                                                                  |
| ✅ | [`color`](https://docs.slack.dev/reference/block-kit/block-elements/color-element/)                                 | `value`, `style`                                                                                                                                                 |
| ✅ | [`date`](https://docs.slack.dev/reference/block-kit/block-elements/date-element/)                                   | `timestamp`, `format`, `timezone`, `url`, `fallback`, `style`                                                                                                    |
| ✅ | [`emoji`](https://docs.slack.dev/reference/block-kit/block-elements/emoji-element/)                                 | `name`, `unicode`, `style`                                                                                                                                       |
| ❌ | [`file`](https://docs.slack.dev/reference/block-kit/block-elements/file-element/)                                   |                                                                                                                                                                  |
| ✅ | [`link`](https://docs.slack.dev/reference/block-kit/block-elements/link-element/)                                   | `text`, `url`, `unsafe`, `from_llm`, `is_slack_url`, `truncated`, `style`                                                                                        |
| ❌ | [`list_record`](https://docs.slack.dev/reference/block-kit/block-elements/list-record-element/)                     |                                                                                                                                                                  |
| ✅ | [`message_mention`](https://docs.slack.dev/reference/block-kit/block-elements/message-mention-element/)             | `channel_id`, `message_ts`, `author_id`, `thread_ts`, `text`, `url`, `style`                                                                                     |
| ❌ | [`salesforce_data_field`](https://docs.slack.dev/reference/block-kit/block-elements/salesforce-data-field-element/) |                                                                                                                                                                  |
| ✅ | [`tag`](https://docs.slack.dev/reference/block-kit/block-elements/tag-element/)                                     | `text`, `color`, `style`                                                                                                                                         |
| ✅ | [`team`](https://docs.slack.dev/reference/block-kit/block-elements/team-element/)                                   | `team_id`, `style`                                                                                                                                               |
| ✅ | [`text`](https://docs.slack.dev/reference/block-kit/block-elements/text-element/)                                   | `text`, `style`                                                                                                                                                  |
| ✅ | [`user`](https://docs.slack.dev/reference/block-kit/block-elements/user-element/)                                   | `user_id`, `style`, `from_llm`                                                                                                                                   |
| ✅ | [`usergroup`](https://docs.slack.dev/reference/block-kit/block-elements/usergroup-element/)                         | `usergroup_id`, `style`                                                                                                                                          |
| ❌ | [`work_object_mention`](https://docs.slack.dev/reference/block-kit/block-elements/work-object-mention-element/)     |                                                                                                                                                                  |
| ❌ | [`workflow_mention`](https://docs.slack.dev/reference/block-kit/block-elements/workflow-mention-element/)           |                                                                                                                                                                  |

### Block elements

|    | Element type                                                                                                         | Available fields                                                                                                                                                             |
|----|----------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ✅ | [`button`](https://docs.slack.dev/reference/block-kit/block-elements/button-element/)                                | `text`, `action_id`, `url`, `value`, `style`, `confirm`, `accessibility_label`, `agent_prompt`, `agent_prompt_display`, `visible_to_user_ids`, `disabled`, `disabled_reason` |
| ❌ | [`channels_select`](https://docs.slack.dev/reference/block-kit/block-elements/select-menu-element/)                  |                                                                                                                                                                              |
| ❌ | [`checkboxes`](https://docs.slack.dev/reference/block-kit/block-elements/checkboxes-element/)                        |                                                                                                                                                                              |
| ❌ | [`conversations_select`](https://docs.slack.dev/reference/block-kit/block-elements/select-menu-element/)             |                                                                                                                                                                              |
| ❌ | [`datepicker`](https://docs.slack.dev/reference/block-kit/block-elements/date-picker-element/)                       |                                                                                                                                                                              |
| ❌ | [`datetimepicker`](https://docs.slack.dev/reference/block-kit/block-elements/datetime-picker-element/)               |                                                                                                                                                                              |
| ❌ | [`external_select`](https://docs.slack.dev/reference/block-kit/block-elements/select-menu-element/)                  |                                                                                                                                                                              |
| ✅ | [`feedback_buttons`](https://docs.slack.dev/reference/block-kit/block-elements/feedback-buttons-element/)            | `positive_button`, `negative_button`, `action_id`, `disabled`, `disabled_reason`                                                                                             |
| ✅ | [`icon_button`](https://docs.slack.dev/reference/block-kit/block-elements/icon-button-element/)                      | `icon`, `text`, `action_id`, `value`, `confirm`, `accessibility_label`, `visible_to_user_ids`, `disabled`, `disabled_reason`                                                 |
| 🏗️ | [`image`](https://docs.slack.dev/reference/block-kit/block-elements/image-element/)                                  | `image_url`, `alt_text`                                                                                                                                                      |
| ❌ | [`multi_channels_select`](https://docs.slack.dev/reference/block-kit/block-elements/multi-select-menu-element/)      |                                                                                                                                                                              |
| ❌ | [`multi_conversations_select`](https://docs.slack.dev/reference/block-kit/block-elements/multi-select-menu-element/) |                                                                                                                                                                              |
| ❌ | [`multi_external_select`](https://docs.slack.dev/reference/block-kit/block-elements/multi-select-menu-element/)      |                                                                                                                                                                              |
| ❌ | [`multi_static_select`](https://docs.slack.dev/reference/block-kit/block-elements/multi-select-menu-element/)        |                                                                                                                                                                              |
| ❌ | [`multi_users_select`](https://docs.slack.dev/reference/block-kit/block-elements/multi-select-menu-element/)         |                                                                                                                                                                              |
| ❌ | [`overflow`](https://docs.slack.dev/reference/block-kit/block-elements/overflow-menu-element/)                       |                                                                                                                                                                              |
| ❌ | [`plain_text_input`](https://docs.slack.dev/reference/block-kit/block-elements/plain-text-input-element/)            |                                                                                                                                                                              |
| ❌ | [`radio_buttons`](https://docs.slack.dev/reference/block-kit/block-elements/radio-button-group-element/)             |                                                                                                                                                                              |
| ❌ | [`static_select`](https://docs.slack.dev/reference/block-kit/block-elements/select-menu-element/)                    |                                                                                                                                                                              |
| ❌ | [`timepicker`](https://docs.slack.dev/reference/block-kit/block-elements/time-picker-element/)                       |                                                                                                                                                                              |
| ✅ | [`url`](https://docs.slack.dev/reference/block-kit/block-elements/url-source-element/)                               | `url`, `text`                                                                                                                                                                |
| ❌ | [`users_select`](https://docs.slack.dev/reference/block-kit/block-elements/select-menu-element/)                     |                                                                                                                                                                              |
| ❌ | [`workflow_button`](https://docs.slack.dev/reference/block-kit/block-elements/workflow-button-element/)              |                                                                                                                                                                              |


## Installation

```ruby
gem 'slack_builder', '~> 0.1.0', require: false
```


## Usage

Please refer to the **Slack Block Kit** [documentation](https://docs.slack.dev/reference/block-kit/blocks/) for available blocks and options.

```ruby
require 'slack_builder'

payload = SlackBuilder.message do
  header 'Hello world :wave:'
  divider
  context do
    mrkdwn '*`Hello`* <https://example.com|world> :wave:'
  end
  image 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Foo', title: 'Blob :ok_hand:', emoji: false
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
    fields do
      mrkdwn '*Priority*'
      mrkdwn '*Critical*'
      plain_text 'High :collision:'
      plain_text '¯\\_(ツ)_/¯', emoji: false
    end
    accessory do
      image 'https://media.giphy.com/media/AcfTF7tyikWyroP0x7/giphy.gif', alt_text: 'Baz'
    end
  end
  section do
    text '*Hello* world :wave:'
    accessory do
      button 'Click me', url: 'https://github.com/cyb-/slack-builder'
    end
  end
  video 'https://www.youtube.com/watch?v=PdaAHMztNVE', thumbnail_url: 'https://media.giphy.com/media/cYNjbM2MvPzM8raKvh/giphy.gif', alt_text: 'Foo', title: 'Bar :collision:'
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
        usergroup SLACK_USERGROUP_ID, client_highlight: true, highlight: true, italic: true
      end
      section do
        channel SLACK_CHANNEL_ID, client_highlight: true, bold: true, strike: true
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
        emoji :wave
      end
    end
    preformatted do
      text 'Hello', italic: true
      user SLACK_USER_ID, unlink: true, highlight: true, bold: true
    end
  end
  divider
  actions do
    button 'Click me :bomb:', url: 'https://github.com/cyb-/slack-builder', style: :danger
  end
end

payload.to_h
# => { blocks: [...] }
```

Pass a string to `SlackBuilder.message` to set the message `text`. With blocks or attachments, Slack displays it in notifications, and screen readers read it instead of the blocks:

```ruby
require 'slack_builder'

payload = SlackBuilder.message '*`Hello`* <https://example.com|world> :wave:' do
  header 'Hello world :wave:'
end

payload.to_h
# => { text: '*`Hello`* <https://example.com|world> :wave:', blocks: [...] }
```

Attach lower-priority content with [secondary attachments](https://docs.slack.dev/legacy/legacy-messaging/legacy-secondary-message-attachments/). Their optional `color` sets the border on their left side:

```ruby
require 'slack_builder'

payload = SlackBuilder.message do
  header 'Hello world :wave:'
  
  attachment color: '#666' do
    rich_text do
      section do
        text 'Woopsie'
        emoji :grimacing
      end
    end
  end
end

payload.to_h
# => { blocks: [...], attachments: [{ blocks: [...], color: '#666' }] }
```

`SlackBuilder.attachment` builds an attachment on its own, e.g., for the `unfurls` of [`chat.unfurl`](https://docs.slack.dev/reference/methods/chat.unfurl/):

```ruby
require 'slack_builder'

attachment = SlackBuilder.attachment color: '#666' do
  header 'Hello world :wave:'
end

attachment.to_h
# => { blocks: [...], color: '#666' }
```

### Calling your own methods

By default, the builders forward the methods they do not know to the object the block is written in, private methods included:

```ruby
require 'slack_builder'

class DeployNotifier
  attr_reader :deploy

  def initialize(deploy)
    @deploy = deploy
  end

  def payload
    SlackBuilder.message deploy_notification do
      header deploy.title
      section deploy_notification
      context do
        mrkdwn "Image: `#{image_reference}`"
      end
    end
  end

  private

  def deploy_notification
    "*#{deploy.version}* is live on #{deploy.environment}"
  end

  def image_reference
    "#{deploy.image_repository}:#{deploy.image_tag}"
  end
end

DeployNotifier.new(deploy).payload.to_h
# => { text: '...', blocks: [...] }
```

> [!NOTE]
> A method the builder knows, `Kernel`'s included, wins over yours: in a `rich_text` section, `link` adds a link element and `type` returns `'rich_text_section'`. The instance variables of your object are not visible in the blocks either. To reach both, take the builder as a block parameter.

A block that takes a parameter receives the builder, and keeps the `self` of the place where it is written: your instance variables and all your methods stay reachable, and the DSL methods are called on the builder:

```ruby
require 'slack_builder'

class DeployNotifier
  def initialize(deploy)
    @deploy = deploy
  end

  def payload
    SlackBuilder.message do |message|
      message.header "#{@deploy.version} is live"
      message.rich_text do |rich_text|
        rich_text.section do |section|
          section.text "#{@deploy.environment} is up to date: "
          section.link 'open the deploy', url: link
        end
      end
    end
  end

  private

  def link
    "https://deploys.example.com/#{@deploy.id}"
  end
end

DeployNotifier.new(deploy).payload.to_h
# => { blocks: [...] }
```

The parameter only changes its own block: a nested block without parameter is evaluated as usual, with the builder as `self`. To read an instance variable in a nested block, take the builder in every block down to it.

### Configuration

The evaluator set with `SlackBuilder.configure` evaluates every DSL block that takes no parameter. It's any object responding to `call(dsl, &blk)`, where `dsl` is the builder the block is written for. The builders do not use its return value. A block that takes a parameter never reaches it: it receives the builder directly (see [Calling your own methods](#calling-your-own-methods)).

| Evaluator                                       | Behavior                                                                                                        |
|-------------------------------------------------|-----------------------------------------------------------------------------------------------------------------|
| `SlackBuilder::Evaluator::Delegating` (default) | Evaluates the block with the builder as `self`, and forwards the methods it does not know to the block receiver |
| `SlackBuilder::Evaluator::InstanceExec`         | Evaluates the block with the builder as `self` only: an unknown method raises a `NameError`                     |

```ruby
SlackBuilder.configure do |config|
  config.evaluator = SlackBuilder::Evaluator::InstanceExec
end
```

Every DSL method is public, so a block that takes a parameter, or your own evaluator, can call them from outside the builder.

### Errors

The builders raise a `SlackBuilder::Error`, a subclass of `ArgumentError`, when the DSL would drop part of what you wrote, e.g., when a field is set twice or gets both a string and a block. They do not validate the payload itself: an empty message or an empty `accessory` block goes out as is, and it is up to Slack to accept or reject it. A call that passes nothing adds nothing, so `actions(&block)` skips the block when `block` is `nil`.

### Sending messages

> [!NOTE]
> The gem has no dependencies: it's up to you to send the message however you want ¯\\_(ツ)_/¯

#### Example using [slack-ruby-client](https://github.com/slack-ruby/slack-ruby-client)
```ruby
require 'slack_builder'

payload = SlackBuilder.message do
  # ...
end
  
client = Slack::Web::Client.new
client.chat_postMessage(channel: '#somewhere', **payload)
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).


## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/cyb-/slack-builder/issues.


## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
