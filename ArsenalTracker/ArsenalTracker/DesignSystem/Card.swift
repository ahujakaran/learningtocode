import SwiftUI

// A ViewModifier lets us write `.card()` on any view instead of repeating
// the same padding/background/cornerRadius dance everywhere. This is how
// you build a design system in SwiftUI without any extra frameworks.
struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(DS.Space.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(DS.Palette.bgRaised)
            .cornerRadius(DS.Radius.card)
    }
}

extension View {
    func card() -> some View {
        modifier(CardStyle())
    }
}
