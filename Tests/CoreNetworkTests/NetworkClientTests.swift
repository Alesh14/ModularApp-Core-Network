import XCTest
@testable import CoreNetwork

final class NetworkClientTests: XCTestCase {

    func testAPIEndpointURLs() {
        XCTAssertEqual(
            APIEndpoint.users.url.absoluteString,
            "https://jsonplaceholder.typicode.com/users"
        )
        XCTAssertEqual(
            APIEndpoint.posts.url.absoluteString,
            "https://jsonplaceholder.typicode.com/posts"
        )
        XCTAssertEqual(
            APIEndpoint.comments.url.absoluteString,
            "https://jsonplaceholder.typicode.com/comments"
        )
    }

    func testNetworkClientInitialization() {
        let client = NetworkClient()
        XCTAssertNotNil(client)
    }

    func testNetworkClientWithCustomSession() {
        let configuration = URLSessionConfiguration.ephemeral
        let session = URLSession(configuration: configuration)
        let client = NetworkClient(session: session)
        XCTAssertNotNil(client)
    }
}
