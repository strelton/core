export interface StreltonOptions {
  maxEvents?: number;
}

export interface CapturedEvent {
  message: string;
  stack?: string;
  context?: unknown;
  timestamp: string;
}

export declare const version: string;
export declare function init(options?: StreltonOptions): {
  version: string;
  maxEvents: number;
};
export declare function captureError(
  error: unknown,
  context?: unknown
): CapturedEvent;
export declare function events(): CapturedEvent[];
export declare function reset(): void;
