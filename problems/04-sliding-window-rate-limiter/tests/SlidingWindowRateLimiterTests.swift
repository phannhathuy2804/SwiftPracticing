import XCTest
@testable import SlidingWindowRateLimiter

final class SlidingWindowRateLimiterTests: XCTestCase {
    
    private var limiter: SlidingWindowRateLimiter!
    
    override func setUp() {
        super.setUp()
        limiter = SlidingWindowRateLimiter(limit: 2, windowSeconds: 10)
        
    }
    
    override func tearDown() {
        super.tearDown()
    }
    
    func testLimiterCycle() throws {
        var dec = try limiter.checkRequest(for: "u1", at: 1)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 1))
        
        dec = try limiter.checkRequest(for: "u1", at: 2)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 0))
        
        dec = try limiter.checkRequest(for: "u1", at: 11)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 0))
    }
    
    func testsametimestamp() throws {
        var dec = try limiter.checkRequest(for: "u1", at: 1)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 1))
        
        dec = try limiter.checkRequest(for: "u1", at: 1)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 0))
        
        dec = try limiter.checkRequest(for: "u1", at: 11)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 1))
    }
    
    func testFullWindow() throws {
        var dec = try limiter.checkRequest(for: "u1", at: 1)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 1))
        
        dec = try limiter.checkRequest(for: "u1", at: 2)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 0))
        
        dec = try limiter.checkRequest(for: "u1", at: 10)
        XCTAssertEqual( dec as RateLimitDecision, .rateLimited(retryAfter: 1))
        
        dec = try limiter.checkRequest(for: "u1", at: 11)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 0))
    }
    
    func testMultipleUsers() throws {
        var dec = try limiter.checkRequest(for: "u1", at: 1)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 1))
        
        dec = try limiter.checkRequest(for: "u2", at: 2)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 1))
        
        dec = try limiter.checkRequest(for: "u2", at: 4)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 0))
        
        dec = try limiter.checkRequest(for: "u1", at: 3)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 0))
        
        dec = try limiter.checkRequest(for: "u1", at: 5)
        XCTAssertEqual( dec as RateLimitDecision, .rateLimited(retryAfter: 6))
        
        dec = try limiter.checkRequest(for: "u2", at: 12)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 0))
    }
    
    func testOrderError() throws {
        var dec = try limiter.checkRequest(for: "u1", at: 4)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 1))
        
        dec = try limiter.checkRequest(for: "u2", at: 4)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 1))
        
        XCTAssertThrowsError(try limiter.checkRequest(for: "u2", at: 1)) {error in
            XCTAssertEqual( error as? RateLimitError, .outOfOrderTimestamp(previous: 4, received: 1))
        }
        
        dec = try limiter.checkRequest(for: "u2", at: 5)
        XCTAssertEqual( dec as RateLimitDecision, .allowed(remaining: 0))
    }
    
}
