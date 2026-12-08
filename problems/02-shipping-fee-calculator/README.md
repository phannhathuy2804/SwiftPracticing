# Problem 2 — Test a shipping fee calculator

Write an XCTest suite for the provided implementation of
`ShippingFeeCalculator.fee(subtotalInCents:method:)`. Aim for 20 minutes.
The calculator is synchronous and takes two values directly.

| Input | Expected result |
| --- | --- |
| Standard shipping, subtotal from 0 through 4,999¢ | 599¢ fee |
| Standard shipping, subtotal of 5,000¢ or more | 0¢ fee |
| Express shipping, any nonnegative subtotal | 1,499¢ fee |
| Either shipping method, negative subtotal | Throws `ShippingFeeError.negativeSubtotal` |

Choose inputs that cover the free-shipping boundary, the minimum valid
subtotal, and both shipping methods. Use `XCTAssertEqual` for exact fees and
`XCTAssertThrowsError` to check the specific error.

Add your test methods to `tests/ShippingFeeCalculatorTests.swift`. From the
package root, run

```sh
swift test --filter ShippingFeeCalculatorTests
```

## Interview follow-up

Which test would catch a change that made standard shipping free only when
the subtotal was greater than 5,000¢?
