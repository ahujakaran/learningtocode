import Foundation

// This is what the rest of the app sees after we strip away all the noise
// from football-data.org's response. Keeping UI models separate from raw
// API shapes is a habit worth forming early — it means an API change
// touches one file (the client), not every view.
struct Fixture: Identifiable, Hashable {
    let id: Int
    let opponent: String
    let competition: String
    let kickoff: Date
    let isHome: Bool
}

// MARK: - API response shapes
//
// These mirror exactly what football-data.org sends back. They live here
// (rather than in the client) only because they're Codable value types and
// small. The `private` keeps them from leaking into views.

struct FootballDataMatchesResponse: Decodable {
    let matches: [APIMatch]
}

struct APIMatch: Decodable {
    struct Team: Decodable {
        let id: Int
        let name: String
    }
    struct Competition: Decodable {
        let name: String
    }

    let id: Int
    let utcDate: Date
    let competition: Competition
    let homeTeam: Team
    let awayTeam: Team
}

extension APIMatch {
    // Arsenal's id on football-data.org. Hardcoded here because this app
    // only ever cares about one team — no point making it configurable.
    static let arsenalTeamID = 57

    func toFixture() -> Fixture {
        let isHome = homeTeam.id == Self.arsenalTeamID
        let opponent = isHome ? awayTeam.name : homeTeam.name
        return Fixture(
            id: id,
            opponent: opponent,
            competition: competition.name,
            kickoff: utcDate,
            isHome: isHome
        )
    }
}
