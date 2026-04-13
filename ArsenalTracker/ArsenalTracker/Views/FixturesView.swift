import SwiftUI

struct FixturesView: View {
    // Three @State properties cover every screen state the view can be in:
    // loading (fixtures empty + error nil), loaded (fixtures has items),
    // error (errorMessage set), or empty (loaded but no fixtures).
    @State private var fixtures: [Fixture] = []
    @State private var errorMessage: String?
    @State private var isLoading = true

    var body: some View {
        NavigationStack {
            Group {
                if isLoading && fixtures.isEmpty {
                    LoadingView()
                } else if let errorMessage, fixtures.isEmpty {
                    VStack { ErrorPill(message: errorMessage) }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if fixtures.isEmpty {
                    EmptyState(symbol: "sportscourt", message: "No upcoming fixtures.")
                } else {
                    list
                }
            }
            .navigationTitle("Fixtures")
            .background(DS.Palette.bg)
            .task { await load() }
            .refreshable { await load() }
        }
    }

    private var list: some View {
        ScrollView {
            LazyVStack(spacing: DS.Space.md) {
                ForEach(fixtures) { fixture in
                    FixtureCard(fixture: fixture)
                }
            }
            .padding(.horizontal, DS.Space.md)
            .padding(.vertical, DS.Space.md)
            .animation(DS.Motion.spring, value: fixtures)
        }
    }

    private func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            fixtures = try await FootballDataClient.fetchUpcomingFixtures()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

private struct FixtureCard: View {
    let fixture: Fixture

    var body: some View {
        VStack(alignment: .leading, spacing: DS.Space.sm) {
            // Home/Away chip + competition sit above the matchup as
            // quiet metadata. The opponent name is the hero.
            HStack(spacing: DS.Space.sm) {
                Text(fixture.isHome ? "HOME" : "AWAY")
                    .font(.caption)
                    .fontWeight(.medium)
                    .padding(.horizontal, DS.Space.sm)
                    .padding(.vertical, 2)
                    .background(DS.Palette.accent.opacity(0.12))
                    .foregroundStyle(DS.Palette.accent)
                    .clipShape(Capsule())

                Text(fixture.competition)
                    .font(.caption)
                    .foregroundStyle(DS.Palette.textDim)
            }

            Text(fixture.isHome ? "vs \(fixture.opponent)" : "at \(fixture.opponent)")
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundStyle(DS.Palette.text)

            Text(fixture.kickoff, format: .dateTime.weekday(.abbreviated).month().day().hour().minute())
                .font(.subheadline)
                .foregroundStyle(DS.Palette.textDim)
        }
        .card()
    }
}
