// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SwiftPractice",
    targets: [
        .target(
            name: "RetryingProfileLoader",
            path: "problems/01-retrying-profile-loader/main"
        ),
        .testTarget(
            name: "RetryingProfileLoaderTests",
            dependencies: ["RetryingProfileLoader"],
            path: "problems/01-retrying-profile-loader/tests"
        ),
        .target(
            name: "ShippingFeeCalculator",
            path: "problems/02-shipping-fee-calculator/main"
        ),
        .testTarget(
            name: "ShippingFeeCalculatorTests",
            dependencies: ["ShippingFeeCalculator"],
            path: "problems/02-shipping-fee-calculator/tests"
        ),
        .target(
            name: "SeatReservationBook",
            path: "problems/03-seat-reservation-book/main"
        ),
        .testTarget(
            name: "SeatReservationBookTests",
            dependencies: ["SeatReservationBook"],
            path: "problems/03-seat-reservation-book/tests"
        ),
        .target(
            name: "SlidingWindowRateLimiter",
            path: "problems/04-sliding-window-rate-limiter/main"
        ),
        .testTarget(
            name: "SlidingWindowRateLimiterTests",
            dependencies: ["SlidingWindowRateLimiter"],
            path: "problems/04-sliding-window-rate-limiter/tests"
        ),
    ]
)
