# Problem 1 — Test a retrying profile loader

Write an XCTest suite for the provided implementation of `ProfileLoader.load(id:)`. The loader fetches a user profile through an injected `ProfileClient`. Aim for 35 minutes.

| Client behavior | Expected loader behavior | Calls |
| --- | --- | --- |
| Returns a profile on the first attempt | Returns that profile | 1 |
| Throws `.temporarilyUnavailable`, then succeeds | Returns the profile from the second attempt | 2 |
| Throws `.temporarilyUnavailable` twice | Throws `.temporarilyUnavailable` | 2 |
| Throws `.notFound` on the first attempt | Throws `.notFound` | 1 |

Use `XCTestCase` with async test methods. Write a test double that returns a scripted sequence of results and records the IDs it receives. Assert the exact sequence of IDs in each test, including that the retry uses the original ID. Keep the tests deterministic and free of network calls and sleeps.

The implementation is in `main/ProfileLoader.swift`. Add your test cases to `tests/ProfileLoaderTests.swift`. From the package root, run:

```sh
swift test --filter ProfileLoaderTests
```

## Interview follow-up

If a test only checked that the loader eventually returned a profile, what retry bugs could still pass? Add a test for one bug your original suite might miss.
