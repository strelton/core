# strelton

Error tracking and application monitoring.

## Install

```bash
dotnet add package strelton
```

## Usage

```csharp
using Strelton;

StreltonSdk.Init(50);

StreltonSdk.CaptureError("checkout failed", "/checkout");

foreach (var captured in StreltonSdk.Events())
{
    Console.WriteLine($"{captured.Message} at {captured.Timestamp}");
}
```

## API

| Member | Purpose |
|---|---|
| `Init(maxEvents)` | Enable capture and set the buffer cap. |
| `CaptureError(message, context)` | Record an error and return the `Event`. |
| `Events()` | Return a copy of the captured buffer. |
| `Reset()` | Clear the buffer and disable capture. |

This is a placeholder release that reserves the package ID. The first real
release will be published under the same name.

- Homepage: https://strelton.com
- Repository: https://github.com/strelton/core
