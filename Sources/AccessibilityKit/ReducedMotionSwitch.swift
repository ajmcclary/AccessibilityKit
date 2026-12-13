import SwiftUI

// MARK: - ReducedMotionSwitch

/// Renders one of two view branches depending on the user's Reduce Motion preference.
private struct ReducedMotionSwitch<Base: View, Normal: View, Reduced: View>: View {
    let content: Base
    @ViewBuilder let normal: (Base) -> Normal
    @ViewBuilder let reduced: (Base) -> Reduced

    @Environment(\.prefersReducedMotion) private var reduceMotion

    var body: some View {
        if reduceMotion {
            reduced(content)
        } else {
            normal(content)
        }
    }
}

extension View {
    /// Provides separate view transforms for normal and reduced-motion contexts.
    ///
    /// When Reduce Motion is enabled, the `reduced` closure is rendered instead
    /// of `normal`. Both closures receive the original view as a parameter.
    public func withReducedMotion(
        @ViewBuilder normal: @escaping (Self) -> some View,
        @ViewBuilder reduced: @escaping (Self) -> some View
    ) -> some View {
        ReducedMotionSwitch(content: self, normal: normal, reduced: reduced)
    }
}
