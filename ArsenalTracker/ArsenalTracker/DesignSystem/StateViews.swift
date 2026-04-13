import SwiftUI

// The three "non-happy-path" states every list screen needs: loading,
// error, and empty. Centralizing them here means both tabs look identical
// when something goes wrong — and adding a third tab in Phase 2 is free.

struct LoadingView: View {
    var body: some View {
        ProgressView()
            .tint(DS.Palette.accent)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct ErrorPill: View {
    let message: String

    var body: some View {
        HStack(spacing: DS.Space.sm) {
            Image(systemName: "exclamationmark.triangle")
            Text(message)
                .font(.subheadline)
                .lineLimit(2)
        }
        .foregroundStyle(DS.Palette.textDim)
        .padding(.horizontal, DS.Space.md)
        .padding(.vertical, DS.Space.sm)
        .background(DS.Palette.bgRaised)
        .clipShape(Capsule())
    }
}

struct EmptyState: View {
    let symbol: String
    let message: String

    var body: some View {
        VStack(spacing: DS.Space.md) {
            Image(systemName: symbol)
                .font(.system(size: 40, weight: .light))
            Text(message)
                .font(.subheadline)
        }
        .foregroundStyle(DS.Palette.textDim)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
