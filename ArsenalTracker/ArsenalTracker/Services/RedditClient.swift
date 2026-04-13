import Foundation

enum RedditClient {
    // Reddit exposes a plain-JSON endpoint for any subreddit by appending
    // `.json` to the URL — no OAuth required for read-only access. The
    // one catch is that Reddit aggressively rate-limits requests with the
    // default URLSession User-Agent, so we must set our own.
    private static let listingURL = URL(
        string: "https://www.reddit.com/r/Gunners/hot.json?limit=15"
    )!

    static func fetchHotPosts() async throws -> [RedditPost] {
        var request = URLRequest(url: listingURL)
        request.setValue(
            "ArsenalTracker/0.1 (learning project)",
            forHTTPHeaderField: "User-Agent"
        )

        let (data, response) = try await URLSession.shared.data(for: request)

        if let http = response as? HTTPURLResponse, !(200..<300).contains(http.statusCode) {
            throw APIError.http(status: http.statusCode)
        }

        let listing = try JSONDecoder().decode(RedditListing.self, from: data)
        return listing.data.children.compactMap { $0.data.toPost() }
    }
}
