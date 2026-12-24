import AccessibilityKit
import SwiftUI
import Testing

/// Exercises the README's "Touch targets and reduced motion" example through the public API.
@Suite("FavoriteButtonExample")
@MainActor
struct FavoriteButtonExampleTests {
    /// Keep in step with the README.
    private struct FavoriteButton: View {
        @State private var isFavorite = false

        var body: some View {
            Button { isFavorite.toggle() } label: {
                Image(systemName: isFavorite ? "star.fill" : "star")
                    .scaleEffect(isFavorite ? 1.2 : 1)
                    .adaptiveAnimation(.spring(duration: 0.3), value: isFavorite)
                    .minimumHitTarget(width: 120)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Favorite")
            .accessibilityAddTraits(isFavorite ? .isSelected : [])
        }
    }

    /// The size, in points, that a view takes when offered no particular size.
    private func idealSize(of view: some View) -> CGSize {
        var measured = CGSize.zero
        ImageRenderer(content: view).render { size, _ in measured = size }
        return measured
    }

    @Test("a width override leaves the height at the platform minimum", arguments: [false, true])
    func favoriteButton_whenWidthOverridden_keepsPlatformHeight(appReduceMotion: Bool) {
        let size = idealSize(of: FavoriteButton().environment(\.appReduceMotion, appReduceMotion))
        #expect(size == CGSize(width: 120, height: HitTarget.platformMinimum))
    }

    @Test("minimumHitTarget keeps the size of content larger than the minimum")
    func minimumHitTarget_whenContentIsLarger_keepsContentSize() {
        let content = Color.black.frame(width: 200, height: 100)
        #expect(idealSize(of: content.minimumHitTarget(width: 120)) == CGSize(width: 200, height: 100))
    }

    @Test("appReduceMotion turns on prefersReducedMotion")
    func prefersReducedMotion_whenAppPrefersReducedMotion_isTrue() {
        var environment = EnvironmentValues()
        environment.appReduceMotion = true
        #expect(environment.prefersReducedMotion)
    }

    @Test("appReduceMotion set outside withReducedMotion selects the reduced branch")
    func withReducedMotion_whenAppPrefersReducedMotion_rendersReducedBranch() {
        let view = Color.black
            .withReducedMotion(
                normal: { $0.frame(width: 10, height: 10) },
                reduced: { $0.frame(width: 30, height: 20) }
            )
            .environment(\.appReduceMotion, true)
        #expect(idealSize(of: view) == CGSize(width: 30, height: 20))
    }
}
