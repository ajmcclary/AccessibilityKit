import SwiftUI

// MARK: - Environment Key

extension EnvironmentValues {
    /// An app-level Reduce Motion preference, honored together with the system setting by
    /// `adaptiveAnimation` and `withReducedMotion`. Clients set it at the root view from their
    /// own setting; it defaults to off, so the system setting alone applies.
    @Entry public var appReduceMotion: Bool = false

    /// Whether motion should be reduced: the system setting or the app's own preference.
    public var prefersReducedMotion: Bool {
        accessibilityReduceMotion || appReduceMotion
    }
}
