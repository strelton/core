# strelton

Error tracking and application monitoring.

## Install

```bash
gem install strelton
```

## Usage

```ruby
require "strelton"

Strelton.init(max_events: 50)

begin
  checkout
rescue => error
  Strelton.capture_error(error, route: "/checkout")
end

puts Strelton.events
```

## API

| Method | Purpose |
|---|---|
| `init(max_events:)` | Enable capture and set the buffer cap. |
| `capture_error(error, context = nil)` | Record an error and return the event hash. |
| `events` | Return a copy of the captured buffer. |
| `reset` | Clear the buffer and disable capture. |

This is a placeholder release that reserves the gem name. The first real
release will be published under the same name.

- Homepage: https://strelton.com
- Repository: https://github.com/strelton/core
