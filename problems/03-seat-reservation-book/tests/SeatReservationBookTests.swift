import XCTest
@testable import SeatReservationBook

final class SeatReservationBookTests: XCTestCase {
    
    private var seats: Set<String>!
    private var seatBooking: SeatReservationBook!
    
    override func setUp() {
        super.setUp()
        seats = ["A1", "A2", "B1", "B2"]
        seatBooking = SeatReservationBook(seats: seats)
    }
    
    override func tearDown() {
        super.tearDown()
    }
    
    func testNewBookSingleSeat() throws {
        let requestedSeat: Set<String> = ["A2"]
        try seatBooking.reserve(requestedSeat, id: "1")
        let availableSeat: Set<String> = ["A1","B1", "B2"]
        XCTAssertEqual(seatBooking.availableSeats, availableSeat)
    }
    
    
    func testNewBookAllSeat() throws {
        let requestedSeat: Set<String> = ["A1", "A2", "B1", "B2"]
        try seatBooking.reserve(requestedSeat, id: "1")
        let availableSeat: Set<String> = []
        XCTAssertEqual(seatBooking.availableSeats, availableSeat)
    }
    
    func testEmptyBooking() throws {
        var requestedSeat: Set<String> = []
        XCTAssertThrowsError(try seatBooking.reserve(requestedSeat, id: "1")) { error in
            XCTAssertEqual(error as? SeatReservationError, .emptySelection)
        }
        
        requestedSeat = ["B1"]
        try seatBooking.reserve(requestedSeat, id: "2")
        let availableSeat: Set<String> = ["A1","A2","B2"]
        XCTAssertEqual(seatBooking.availableSeats, availableSeat)
    }
    
    func testDuplicateIds() throws {
        var requestedSeat: Set<String> = ["A1"]
        try seatBooking.reserve(requestedSeat, id: "1")
        
        requestedSeat = ["A2"]
        XCTAssertThrowsError(try seatBooking.reserve(requestedSeat, id: "1")) { error in
            XCTAssertEqual(error as? SeatReservationError, .duplicateReservationID("1"))
        }
        
        requestedSeat = ["B1"]
        try seatBooking.reserve(requestedSeat, id: "2")
        let availableSeat: Set<String> = ["A2", "B2"]
        XCTAssertEqual(seatBooking.availableSeats, availableSeat)
    }
    
    func testUnavailbleSeat() throws {
        var requestedSeat: Set<String> = ["A1"]
        try seatBooking.reserve(requestedSeat, id: "1")
        
        requestedSeat = ["A1"]
        XCTAssertThrowsError(try seatBooking.reserve(requestedSeat, id: "2")) { error in
            XCTAssertEqual(error as? SeatReservationError, .unavailableSeats(["A1"]))
        }
        
        requestedSeat = ["B1"]
        try seatBooking.reserve(requestedSeat, id: "2")
        
        let availableSeat: Set<String> = ["A2", "B2"]
        XCTAssertEqual(seatBooking.availableSeats, availableSeat)
    }
    
    func testCancelBookedSeat() throws {
        let requestedSeat: Set<String> = ["A1"]
        try seatBooking.reserve(requestedSeat, id: "1")
        try seatBooking.cancel(id: "1")
        let availableSeat: Set<String> = ["A1","A2","B1","B2"]

        XCTAssertEqual(seatBooking.availableSeats, availableSeat)
    }
    
    func testCancelInvalidBooking() throws {
        XCTAssertThrowsError(try seatBooking.cancel(id: "1")) { error in
            XCTAssertEqual(error as? SeatReservationError, .unknownReservationID("1"))
        }
    }
    
    
}
