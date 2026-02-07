import Foundation

public enum APIEndpoint {
    case users
    case posts
    case comments

    public var url: URL {
        let base = "https://jsonplaceholder.typicode.com"
        switch self {
        case .users: return URL(string: "\(base)/users")!
        case .posts: return URL(string: "\(base)/posts")!
        case .comments: return URL(string: "\(base)/comments")!
        }
    }
}
