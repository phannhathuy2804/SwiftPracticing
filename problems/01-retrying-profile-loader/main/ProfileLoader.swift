struct Profile: Equatable {
    let id: String
    let name: String
}

enum ProfileError: Error, Equatable {
    case temporarilyUnavailable
    case notFound
}

protocol ProfileClient {
    func fetchProfile(id: String) async throws -> Profile
}

struct ProfileLoader {
    let client: any ProfileClient

    func load(id: String) async throws -> Profile {
        do {
            return try await client.fetchProfile(id: id)
        } catch ProfileError.temporarilyUnavailable {
            return try await client.fetchProfile(id: id)
        }
    }
}
