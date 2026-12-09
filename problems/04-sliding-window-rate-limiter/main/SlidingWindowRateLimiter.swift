enum RateLimitDecision: Equatable {
    case allowed(remaining: Int)
    case rateLimited(retryAfter: UInt64)
}

enum RateLimitError: Error, Equatable {
    case outOfOrderTimestamp(previous: UInt64, received: UInt64)
}

struct SlidingWindowRateLimiter {
    private struct ClientHistory {
        var lastCheck: UInt64
        var allowedRequests: [UInt64] = []
    }

    private let limit: Int
    private let windowSeconds: UInt64
    private var histories: [String: ClientHistory] = [:]

    init(limit: Int, windowSeconds: UInt64) {
        precondition(limit > 0, "Request limit must be positive")
        precondition(windowSeconds > 0, "Window duration must be positive")
        self.limit = limit
        self.windowSeconds = windowSeconds
    }

    mutating func checkRequest(for clientID: String, at timestamp: UInt64) throws -> RateLimitDecision {
        var history = histories[clientID] ?? ClientHistory(lastCheck: timestamp)
        guard timestamp >= history.lastCheck else {
            throw RateLimitError.outOfOrderTimestamp(previous: history.lastCheck, received: timestamp)
        }

        history.lastCheck = timestamp
        history.allowedRequests.removeAll { timestamp - $0 >= windowSeconds }

        if history.allowedRequests.count == limit, let oldest = history.allowedRequests.first {
            histories[clientID] = history
            return .rateLimited(retryAfter: windowSeconds - (timestamp - oldest))
        }

        history.allowedRequests.append(timestamp)
        histories[clientID] = history
        return .allowed(remaining: limit - history.allowedRequests.count)
    }
}
