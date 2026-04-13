import SwiftUI

struct ChatterView: View {
    @State private var posts: [RedditPost] = []
    @State private var errorMessage: String?
    @State private var isLoading = true

    var body: some View {
        NavigationStack {
            Group {
                if isLoading && posts.isEmpty {
                    LoadingView()
                } else if let errorMessage, posts.isEmpty {
                    VStack { ErrorPill(message: errorMessage) }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if posts.isEmpty {
                    EmptyState(symbol: "bubble.left.and.bubble.right", message: "No posts right now.")
                } else {
                    list
                }
            }
            .navigationTitle("Chatter")
            .background(DS.Palette.bg)
            .task { await load() }
            .refreshable { await load() }
        }
    }

    private var list: some View {
        ScrollView {
            LazyVStack(spacing: DS.Space.md) {
                ForEach(posts) { post in
                    // Link lets users tap through to Reddit in Safari
                    // without any SFSafariViewController plumbing — the
                    // simplest thing that works, and it respects the
                    // user's default browser.
                    Link(destination: post.url) {
                        PostCard(post: post)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, DS.Space.md)
            .padding(.vertical, DS.Space.md)
            .animation(DS.Motion.spring, value: posts)
        }
    }

    private func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            posts = try await RedditClient.fetchHotPosts()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

private struct PostCard: View {
    let post: RedditPost

    var body: some View {
        VStack(alignment: .leading, spacing: DS.Space.sm) {
            Text(post.title)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundStyle(DS.Palette.text)
                .multilineTextAlignment(.leading)

            HStack(spacing: DS.Space.md) {
                Label("\(post.score)", systemImage: "arrow.up")
                Label("\(post.commentCount)", systemImage: "bubble.right")
                Spacer()
                Image(systemName: "arrow.up.right.square")
            }
            .font(.caption)
            .foregroundStyle(DS.Palette.textDim)
        }
        .card()
    }
}
