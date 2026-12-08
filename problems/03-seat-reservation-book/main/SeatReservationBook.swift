enum SeatReservationError: Error, Equatable {
    case duplicateReservationID(String)
    case emptySelection
    case unavailableSeats(Set<String>)
    case unknownReservationID(String)
}

struct SeatReservationBook {
    private let seats: Set<String>
    private var reservations: [String: Set<String>] = [:]

    init(seats: Set<String>) {
        self.seats = seats
    }

    var availableSeats: Set<String> {
        reservations.values.reduce(seats) { available, reserved in
            available.subtracting(reserved)
        }
    }

    mutating func reserve(_ requestedSeats: Set<String>, id: String) throws {
        guard reservations[id] == nil else {
            throw SeatReservationError.duplicateReservationID(id)
        }
        guard !requestedSeats.isEmpty else {
            throw SeatReservationError.emptySelection
        }

        let unavailableSeats = requestedSeats.subtracting(availableSeats)
        guard unavailableSeats.isEmpty else {
            throw SeatReservationError.unavailableSeats(unavailableSeats)
        }

        reservations[id] = requestedSeats
    }

    mutating func cancel(id: String) throws {
        guard reservations.removeValue(forKey: id) != nil else {
            throw SeatReservationError.unknownReservationID(id)
        }
    }
}
