//! Error tracking and application monitoring.

use std::sync::{Mutex, OnceLock};
use std::time::{SystemTime, UNIX_EPOCH};

const DEFAULT_MAX_EVENTS: usize = 100;

/// A captured error event.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Event {
    pub message: String,
    pub context: Option<String>,
    pub timestamp_ms: u128,
}

struct State {
    enabled: bool,
    max_events: usize,
    buffer: Vec<Event>,
}

fn state() -> &'static Mutex<State> {
    static STATE: OnceLock<Mutex<State>> = OnceLock::new();
    STATE.get_or_init(|| {
        Mutex::new(State {
            enabled: false,
            max_events: DEFAULT_MAX_EVENTS,
            buffer: Vec::new(),
        })
    })
}

/// Returns the crate version.
pub fn version() -> &'static str {
    env!("CARGO_PKG_VERSION")
}

/// Enables capture and sets the in-memory buffer cap.
pub fn init(max_events: usize) -> usize {
    let mut state = state().lock().unwrap();
    state.enabled = true;
    state.max_events = max_events;
    state.max_events
}

/// Records an error and returns the event.
pub fn capture_error(message: impl Into<String>, context: Option<&str>) -> Event {
    let event = Event {
        message: message.into(),
        context: context.map(str::to_owned),
        timestamp_ms: SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .map(|d| d.as_millis())
            .unwrap_or(0),
    };

    let mut state = state().lock().unwrap();
    if state.enabled {
        state.buffer.push(event.clone());
        if state.buffer.len() > state.max_events {
            state.buffer.remove(0);
        }
    }

    event
}

/// Returns a copy of the captured buffer.
pub fn events() -> Vec<Event> {
    state().lock().unwrap().buffer.clone()
}

/// Clears the buffer and disables capture.
pub fn reset() {
    let mut state = state().lock().unwrap();
    state.buffer.clear();
    state.enabled = false;
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn buffer_respects_cap() {
        init(2);
        capture_error("first", None);
        capture_error("second", Some("route"));
        capture_error("third", None);

        let captured = events();
        assert_eq!(captured.len(), 2);
        assert_eq!(captured[1].message, "third");
        reset();
    }

    #[test]
    fn reset_clears_state() {
        init(5);
        capture_error("boom", None);
        assert_eq!(events().len(), 1);
        reset();
        assert!(events().is_empty());
    }
}
