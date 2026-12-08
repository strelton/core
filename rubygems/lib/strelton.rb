require "time"
require_relative "strelton/version"

module Strelton
  class << self
    def init(max_events: 100)
      @enabled = true
      @max_events = max_events
      { version: VERSION, max_events: max_events }
    end

    def capture_error(error, context = nil)
      event = {
        message: error.to_s,
        context: context,
        timestamp: Time.now.utc.iso8601
      }

      if @enabled
        @buffer ||= []
        @buffer << event
        @buffer.shift while @buffer.size > (@max_events || 100)
      end

      event
    end

    def events
      (@buffer || []).dup
    end

    def reset
      @buffer = []
      @enabled = false
    end
  end
end
