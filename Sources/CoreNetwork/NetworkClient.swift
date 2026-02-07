import Foundation

public protocol NetworkClientProtocol {
    func request(endpoint: APIEndpoint) async throws -> Data
}

public final class NetworkClient: NetworkClientProtocol {
    private let session: URLSession

    public init(session: URLSession = .shared) {
        self.session = session
    }

    public func request(endpoint: APIEndpoint) async throws -> Data {
        let (data, _) = try await session.data(from: endpoint.url)
        return data
    }
}
