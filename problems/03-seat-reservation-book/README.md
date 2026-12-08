# Problem 3 — Test a seat reservation book

A theater lets a customer reserve several seats under one reservation ID.
Write an XCTest suite for the provided `SeatReservationBook`. Aim for 30–40
minutes. Use a fresh book for each test and inspect its public-facing state
through `availableSeats`.

## Behavior

- A new book starts with all configured seats available.
- `reserve(_:id:)` reserves the entire selection if every requested seat is
  available. The reserved seats disappear from `availableSeats`.
- A reservation ID must be unique among active reservations. Validation
  checks the ID first, then whether the selection is empty, then whether the
  requested seats are available.
- The errors are `.duplicateReservationID(id)`, `.emptySelection`, and
  `.unavailableSeats(seats)`. The last error reports exactly the requested
  seats that are already reserved or absent from the configured inventory.
- `cancel(id:)` releases all seats for that reservation. Other reservations
  keep their seats. A canceled ID can be used again.
- Canceling an unknown ID throws `.unknownReservationID(id)`. Any failed
  operation leaves both seat availability and active reservations as they
  were before the call.

## Your task

Test successful reservations and cancellations, each error case, and a
sequence with more than one reservation. Assert exact seat sets and exact
errors, including their associated values. Use subsequent operations to
check what happened to a reservation ID when availability alone cannot tell
you.

Add your cases to `tests/SeatReservationBookTests.swift`. From the package
root, run

```sh
swift test --filter SeatReservationBookTests
```

## Interview follow-up

A failed reservation leaves the same `availableSeats` as before, but the
implementation accidentally consumes the requested ID. How would you catch
that through the public interface?
