"""strelton - error tracking and application monitoring."""

from __future__ import annotations

from datetime import datetime, timezone
from typing import Any, Dict, List, Optional

__version__ = "0.0.2"

__all__ = ["init", "capture_error", "events", "reset", "__version__"]

_enabled = False
_max_events = 100
_buffer: List[Dict[str, Any]] = []


def init(max_events: int = 100) -> Dict[str, Any]:
    """Enable capture and set the in-memory buffer cap."""
    global _enabled, _max_events
    _enabled = True
    _max_events = max_events
    return {"version": __version__, "max_events": _max_events}


def capture_error(error: Any, context: Optional[Any] = None) -> Dict[str, Any]:
    """Record an error and return the event dict."""
    event = {
        "message": str(error),
        "stack": getattr(error, "__traceback__", None) is not None,
        "context": context,
        "timestamp": datetime.now(timezone.utc).isoformat(),
    }
    if _enabled:
        _buffer.append(event)
        if len(_buffer) > _max_events:
            _buffer.pop(0)
    return event


def events() -> List[Dict[str, Any]]:
    """Return a copy of the captured buffer."""
    return list(_buffer)


def reset() -> None:
    """Clear the buffer and disable capture."""
    global _enabled
    _buffer.clear()
    _enabled = False

