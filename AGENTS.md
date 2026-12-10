# Swift XCTest interview practice

This Swift package is for Apple SDET interview practice. The user wants to
practice writing and reviewing XCTest cases. Provide the full Swift implementation
for each new exercise. Keep the exercise focused on writing tests.

## Project layout

- `Package.swift` declares the library and XCTest targets for each problem.
- `problems-template/` contains the `main/` and `tests/` folder layout.
- `problems/NN-short-name/` contains a `README.md`, the completed implementation
  in `main/`, and an XCTest starter in `tests/`.
- Native macOS UI challenges include an Xcode project with an app and an
  XCUITest target. Run them using the challenge README's Xcode instructions.

## Adding a challenge

1. Inspect `problems/` and `Package.swift` and use the next unused number.
2. Choose a new behavior to test and raise the difficulty gradually. The user
   prefers practical scenarios with meaningful edge cases. For now, make
   challenges deterministic and self-contained, with no mocks or stubs required.
3. Write the complete implementation in `main/`. Document expected behavior,
   edge cases, and the test command in the README. Include a short interview
   follow-up when it fits.
4. Add an `XCTestCase` starter with `@testable import` in `tests/` and register
   both targets in `Package.swift`. Leave the test methods for the user.
5. Verify that the package builds and that the implementation matches the
   contract. If verification requires solution tests, run them in a temporary
   copy. Preserve the user's earlier exercises and tests.

Once test methods exist, run the exercise from the package root with
`swift test --filter <XCTestCaseClass>`.

## Reviewing and sharing solutions

For a review, read the exercise contract and the user's current XCTest file,
then run the relevant tests. Report what passed and tie coverage gaps to a
specific regression that could slip through. For re-reviews, call out gaps
the revision closed. Keep reviews read-only unless the user asks for edits.
Show requested solutions and suggested test code inline in chat by default.

## Exercises so far

| Problem | Focus |
| --- | --- |
| 01 Retry a profile load | Async XCTest, retry behavior, and a scripted stub |
| 02 Calculate shipping fees | Boundary values, exact return values, and typed errors |
| 03 Reserve theater seats | Multiple active bookings, all-or-nothing reservations, validation order, and reservation ID reuse |
| 04 Rate-limit requests | Sliding-window boundaries, retry timing, per-client state, and out-of-order timestamps |
| 05 Test a macOS checklist | XCUITest, accessibility identifiers, and assertions about visible state |
| 06 Test a macOS device catalog | XCUITest, search results, and selection across filtering |
