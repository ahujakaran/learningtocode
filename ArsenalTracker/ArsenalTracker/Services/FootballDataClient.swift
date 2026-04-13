import Foundation

// Wraps everything we need from football-data.org. One function for now —
// `fetchUpcomingFixtures()` — but the shape is deliberate: if Phase 3 adds
// odds or league-table calls, they slot in here next to this one.
enum FootballDataClient {
    private static let baseURL = URL(string: "https://api.football-data.org/v4")!

    static func fetchUpcomingFixtures() async throws -> [Fixture] {
        var url = baseURL.appendingPathComponent("teams/\(APIMatch.arsenalTeamID)/matches")
        url.append(queryItems: [URLQueryItem(name: "status", value: "SCHEDULED")])

        var request = URLRequest(url: url)
        // football-data.org authenticates via a custom header rather than
        // Bearer tokens. Their docs are clear about this.
        request.setValue(Secrets.footballDataKey, forHTTPHeaderField: "X-Auth-Token")

        let (data, response) = try await URLSession.shared.data(for: request)

        // Any non-2xx needs to surface as a readable error, not a decode
        // failure a few lines later.
        if let http = response as? HTTPURLResponse, !(200..<300).contains(http.statusCode) {
            throw APIError.http(status: http.statusCode)
        }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        let payload = try decoder.decode(FootballDataMatchesResponse.self, from: data)
        return payload.matches
            .map { $0.toFixture() }
            .sorted { $0.kickoff < $1.kickoff }
    }
}

enum APIError: LocalizedError {
    case http(status: Int)

    var errorDescription: String? {
        switch self {
        case .http(let status):
            // 403 is the common one — it means the API key is missing or
            // the free tier doesn't cover this endpoint. Worth calling out
            // explicitly so a learner isn't hunting for a generic "error".
            if status == 403 {
                return "Access denied (403). Check your football-data.org API key."
            }
            return "Server returned \(status)."
        }
    }
}
