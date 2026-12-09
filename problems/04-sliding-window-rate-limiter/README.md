# Problem 04 — Test a sliding-window rate limiter

An API limits how many requests each client can send in a rolling time window.
Write an XCTest suite for the provided `SlidingWindowRateLimiter`. Aim for
40–50 minutes. Pass timestamps directly in your tests so they run without
sleeping or reading a clock.

## Behavior

- Initialize the limiter with a positive request `limit` and a positive
  `windowSeconds`. These are required preconditions for creating a limiter.
- `checkRequest(for:at:)` takes a client ID and a `UInt64` timestamp in whole
  seconds. Each client has its own quota and timestamp history. Equal timestamps
  are valid, and each allowed request counts separately.
- At time `t`, an earlier allowed request counts if its age is strictly less
  than `windowSeconds`. At exactly `windowSeconds` old it expires and frees one
  slot. Expiration is based on when each request was allowed.
- If there is room, the limiter records the new request and returns
  `.allowed(remaining: n)`, where `n` is the number of free slots after it does so.
- If the window is full, it returns `.rateLimited(retryAfter: seconds)`, where
  `seconds` is the time until the oldest counted request expires. A denied
  request uses no quota and does not extend the window.
- A timestamp earlier than that client's most recent valid check throws
  `.outOfOrderTimestamp(previous:received:)`. Allowed and denied checks both
  advance the most recent timestamp. A throwing check leaves the client's history
  unchanged.

For a limit of two and a 10-second window, requests at `100` and `103` are
allowed with one and zero slots remaining, respectively. A request at `109`
is denied with a retry delay of one second. At `110`, the request at `100` has
expired. A new request uses that slot and leaves zero slots remaining.

## Your task

Use exact decisions and error values in your assertions. Design request
sequences that show how time, denials, and client identity affect later
requests.

Add your cases to `tests/SlidingWindowRateLimiterTests.swift`. Run them from
the package root with this command.

```sh
swift test --filter SlidingWindowRateLimiterTests
```

## Interview follow-up

Suppose the API adds a quota shared by all clients. How would you test that a
request denied by either quota consumes no slots in either quota?
