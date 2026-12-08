# strelton

Error tracking and application monitoring.

## Install

```toml
[dependencies]
strelton = "0.0.1"
```

## Usage

```rust
use strelton;

strelton::init(50);

strelton::capture_error("checkout failed", Some("/checkout"));

for event in strelton::events() {
    println!("{} at {}", event.message, event.timestamp_ms);
}
```

## API

| Function | Purpose |
|---|---|
| `init(max_events)` | Enable capture and set the buffer cap. |
| `capture_error(message, context)` | Record an error and return the `Event`. |
| `events()` | Return a copy of the captured buffer. |
| `reset()` | Clear the buffer and disable capture. |

This is a placeholder release that reserves the crate name. The first real
release will be published under the same name.

- Homepage: https://strelton.com
- Repository: https://github.com/strelton/core
