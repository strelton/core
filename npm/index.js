'use strict';

const { version } = require('./package.json');

const state = {
  enabled: false,
  maxEvents: 100,
  buffer: [],
};

function init(options = {}) {
  state.enabled = true;
  state.maxEvents = options.maxEvents ?? 100;
  return { version, maxEvents: state.maxEvents };
}

function captureError(error, context) {
  const event = {
    message: error instanceof Error ? error.message : String(error),
    stack: error instanceof Error ? error.stack : undefined,
    context,
    timestamp: new Date().toISOString(),
  };

  if (state.enabled) {
    state.buffer.push(event);
    if (state.buffer.length > state.maxEvents) state.buffer.shift();
  }

  return event;
}

function events() {
  return state.buffer.slice();
}

function reset() {
  state.buffer = [];
  state.enabled = false;
}

module.exports = { init, captureError, events, reset, version };
