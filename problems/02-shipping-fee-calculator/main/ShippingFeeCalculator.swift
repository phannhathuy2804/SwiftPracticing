enum ShippingMethod {
    case standard
    case express
}

enum ShippingFeeError: Error, Equatable {
    case negativeSubtotal
}

enum ShippingFeeCalculator {
    static func fee(
        subtotalInCents: Int,
        method: ShippingMethod
    ) throws -> Int {
        guard subtotalInCents >= 0 else {
            throw ShippingFeeError.negativeSubtotal
        }

        switch method {
        case .standard:
            return subtotalInCents >= 5_000 ? 0 : 599
        case .express:
            return 1_499
        }
    }
}
