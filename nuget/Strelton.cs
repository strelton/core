using System;
using System.Collections.Generic;

namespace Strelton
{
    /// <summary>A captured error event.</summary>
    public sealed class Event
    {
        public string Message { get; set; }
        public string Context { get; set; }
        public DateTimeOffset Timestamp { get; set; }
    }

    /// <summary>Error tracking and application monitoring.</summary>
    public static class StreltonSdk
    {
        private static readonly object Gate = new object();
        private static readonly List<Event> Buffer = new List<Event>();
        private static bool _enabled;
        private static int _maxEvents = 100;

        public static string Version => "0.0.1";

        /// <summary>Enables capture and sets the in-memory buffer cap.</summary>
        public static int Init(int maxEvents = 100)
        {
            lock (Gate)
            {
                _enabled = true;
                _maxEvents = maxEvents;
                return _maxEvents;
            }
        }

        /// <summary>Records an error and returns the event.</summary>
        public static Event CaptureError(string message, string context = null)
        {
            var captured = new Event
            {
                Message = message,
                Context = context,
                Timestamp = DateTimeOffset.UtcNow
            };

            lock (Gate)
            {
                if (_enabled)
                {
                    Buffer.Add(captured);
                    while (Buffer.Count > _maxEvents)
                    {
                        Buffer.RemoveAt(0);
                    }
                }
            }

            return captured;
        }

        /// <summary>Returns a copy of the captured buffer.</summary>
        public static IReadOnlyList<Event> Events()
        {
            lock (Gate)
            {
                return Buffer.ToArray();
            }
        }

        /// <summary>Clears the buffer and disables capture.</summary>
        public static void Reset()
        {
            lock (Gate)
            {
                Buffer.Clear();
                _enabled = false;
            }
        }
    }
}
