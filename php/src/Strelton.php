<?php

declare(strict_types=1);

namespace Strelton;

final class Strelton
{
    private static bool $enabled = false;

    private static int $maxEvents = 100;

    /** @var list<Event> */
    private static array $buffer = [];

    public static function version(): string
    {
        return '0.0.1';
    }

    /** @return array{version: string, max_events: int} */
    public static function init(int $maxEvents = 100): array
    {
        self::$enabled = true;
        self::$maxEvents = $maxEvents;

        return ['version' => self::version(), 'max_events' => $maxEvents];
    }

    public static function captureError(string $message, ?string $context = null): Event
    {
        $event = new Event($message, $context, gmdate('c'));

        if (self::$enabled) {
            self::$buffer[] = $event;
            while (count(self::$buffer) > self::$maxEvents) {
                array_shift(self::$buffer);
            }
        }

        return $event;
    }

    /** @return list<Event> */
    public static function events(): array
    {
        return self::$buffer;
    }

    public static function reset(): void
    {
        self::$buffer = [];
        self::$enabled = false;
    }
}
