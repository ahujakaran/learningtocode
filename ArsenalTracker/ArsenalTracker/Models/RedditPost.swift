import Foundation

// Same pattern as Fixture: a clean UI model plus the messy API shapes
// needed to decode Reddit's JSON. Reddit wraps everything in `data` objects
// several layers deep, which is why the decoding looks chunkier than you'd
// expect for something this simple.

struct RedditPost: Identifiable, Hashable {
    let id: String
    let title: String
    let score: Int
    let commentCount: Int
    let url: URL
}

struct RedditListing: Decodable {
    struct Data: Decodable {
        let children: [Child]
    }
    struct Child: Decodable {
        let data: PostData
    }
    struct PostData: Decodable {
        let id: String
        let title: String
        let score: Int
        let num_comments: Int
        let permalink: String
    }

    let data: Data
}

extension RedditListing.PostData {
    func toPost() -> RedditPost? {
        // Reddit gives us a relative path; we build the full URL ourselves.
        // If anything is malformed we drop the post rather than crash.
        guard let url = URL(string: "https://www.reddit.com" + permalink) else {
            return nil
        }
        return RedditPost(
            id: id,
            title: title,
            score: score,
            commentCount: num_comments,
            url: url
        )
    }
}
