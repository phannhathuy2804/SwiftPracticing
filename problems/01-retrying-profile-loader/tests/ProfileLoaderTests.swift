import XCTest
@testable import RetryingProfileLoader

final class ProfileLoaderTests: XCTestCase {

    private let userId = "u-10"
    
    override func setUp() {
        super.setUp()
    }
    
    override func tearDown() {
        super.tearDown()
    }
    
    func testReturnProfile() async throws {
        let expected = Profile(id: "u-10", name: "James")
        let client = ProfileClientStub(results: [.success(expected)])
        let loader = ProfileLoader(client: client)
        
        let actual = try await loader.load(id:userId)
        XCTAssertEqual(actual, expected)
        
    }
    
    
    private final class ProfileClientStub: ProfileClient {
        private var results: [Result<Profile, ProfileError>]
        private(set) var requestedIds: [String] = []
        
        init(results: [Result<Profile, ProfileError>]) {
            self.results = results
        }
        
        func fetchProfile(id: String) async throws -> Profile {
            requestedIds.append(id)
            guard !results.isEmpty else {
                throw UnexpectedRequest()
            }
            
            return try results.removeFirst().get()
        }
        private struct UnexpectedRequest: Error {}

    }
}
