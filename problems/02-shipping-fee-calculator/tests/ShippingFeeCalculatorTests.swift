import XCTest
@testable import ShippingFeeCalculator

final class ShippingFeeCalculatorTests: XCTestCase {
    
    override func setUp() {
        super.setUp()
    }
    
    override func tearDown() {
        super.tearDown()
    }
    
    func testStandardShippingWithFee() throws {
        let fee = try ShippingFeeCalculator.fee(subtotalInCents: 4999, method: ShippingMethod
            .standard)
        
        XCTAssertEqual(fee, 599)
    }
    
    func testStandardShippingWithZeroBalance() throws {
        let fee = try ShippingFeeCalculator.fee(subtotalInCents: 0, method: ShippingMethod
            .standard)
        
        XCTAssertEqual(fee, 599)
    }
    
    func testStandardShippingFree() throws {
        let fee = try ShippingFeeCalculator.fee(subtotalInCents: 5000, method: ShippingMethod
            .standard)
        
        XCTAssertEqual(fee, 0)
    }
    
    func testExpressShipping() throws {
        let fee = try ShippingFeeCalculator.fee(subtotalInCents: 4999, method: ShippingMethod
            .express)
        
        XCTAssertEqual(fee, 1499)
    }
    
    func testExpressShippingFreeAtBoundary() throws {
        let fee = try ShippingFeeCalculator.fee(subtotalInCents: 5000, method: ShippingMethod
            .express)
        
        XCTAssertEqual(fee, 1499)
    }
    
    func testNegativeAmount() throws {
        XCTAssertThrowsError(try ShippingFeeCalculator.fee(subtotalInCents: -1, method: .standard)) { error in
            XCTAssertEqual(error as? ShippingFeeError, .negativeSubtotal)
        }
    }
}
