<?php

declare(strict_types=1);

namespace Strelton;

final class Event
{
    public function __construct(
        public readonly string $message,
        public readonly ?string $context,
        public readonly string $timestamp
    ) {
    }
}
