# strelton

Error tracking and application monitoring.

## Install

```bash
pip install strelton
```

## Usage

```python
import strelton

strelton.init(max_events=50)

try:
    checkout()
except Exception as error:
    strelton.capture_error(error, {"route": "/checkout"})

print(strelton.events())
```

## API

| Function | Purpose |
|---|---|
| `init(max_events=100)` | Enable capture and set the buffer cap. |
| `capture_error(error, context=None)` | Record an error and return the event dict. |
| `events()` | Return a copy of the captured buffer. |
| `reset()` | Clear the buffer and disable capture. |

Ships `py.typed`, so type checkers pick up the annotations.

This is a placeholder release that reserves the package name. The first real
release will be published under the same name.

- Homepage: https://strelton.com
- Repository: https://github.com/strelton/core
