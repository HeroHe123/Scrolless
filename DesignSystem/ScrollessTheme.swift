import SwiftUI

enum ScrollessTheme {
    static let background = Color(red: 0.04, green: 0.05, blue: 0.07)
    static let card = Color(red: 0.09, green: 0.10, blue: 0.13)
    static let cardSecondary = Color(red: 0.12, green: 0.13, blue: 0.17)
    static let accent = Color(red: 0.41, green: 0.55, blue: 1.0)
    static let accentSoft = Color(red: 0.52, green: 0.42, blue: 0.98)
    static let success = Color(red: 0.18, green: 0.78, blue: 0.48)
    static let warning = Color(red: 1.0, green: 0.38, blue: 0.37)
    static let textPrimary = Color.white
    static let textSecondary = Color.white.opacity(0.64)
}

struct ScrollessBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                LinearGradient(
                    colors: [
                        ScrollessTheme.background,
                        Color.black,
                        ScrollessTheme.background.opacity(0.95)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
    }
}

extension View {
    func scrollessBackground() -> some View {
        modifier(ScrollessBackground())
    }
}
