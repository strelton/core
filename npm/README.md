# strelton

Error tracking and application monitoring.

## Install

```bash
npm install strelton
```

## Usage

```js
const strelton = require('strelton');

strelton.init({ maxEvents: 50 });

try {
  checkout();
} catch (error) {
  strelton.captureError(error, { route: '/checkout' });
}

console.log(strelton.events());
```

## API

| Function | Purpose |
|---|---|
| `init(options)` | Enable capture. `options.maxEvents` caps the in-memory buffer. |
| `captureError(error, context)` | Record an error and return the event object. |
| `events()` | Return a copy of the captured buffer. |
| `reset()` | Clear the buffer and disable capture. |

This is a placeholder release that reserves the package name. The first real
release will be published under the same name.

- Homepage: https://strelton.com
- Repository: https://github.com/strelton/core
