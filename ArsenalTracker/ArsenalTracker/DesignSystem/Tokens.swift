import SwiftUI

// All design decisions live here. If you want to tweak the look of the app,
// start in this file — views reference DS.* rather than hardcoded values so
// one change ripples everywhere.
enum DS {
    enum Palette {
        // Arsenal red. Used ONLY as an accent — never as a background.
        // Backgrounds come from semantic system colors below so Dark Mode
        // and high-contrast modes work without any extra code.
        static let accent    = Color(red: 0xEF / 255, green: 0x01 / 255, blue: 0x07 / 255)

        static let bg        = Color(.systemBackground)
        static let bgRaised  = Color(.secondarySystemBackground)
        static let text      = Color(.label)
        static let textDim   = Color(.secondaryLabel)
        static let divider   = Color(.separator)
    }

    // 4pt grid. Sticking to these keeps vertical rhythm consistent across
    // every screen, which is most of what makes a layout feel "designed".
    enum Space {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
    }

    enum Radius {
        static let card: CGFloat = 16
    }

    enum Motion {
        // A single spring used everywhere. Reusing one curve makes the app
        // feel cohesive — different springs in different places feel chaotic.
        static let spring = Animation.spring(response: 0.4, dampingFraction: 0.85)
    }
}
