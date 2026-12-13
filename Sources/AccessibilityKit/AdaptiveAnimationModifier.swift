import DesignTokens
import SwiftUI

// MARK: - AdaptiveAnimationModifier

/// Applies an animation that automatically substitutes a reduced-motion fallback
/// when the user has enabled Reduce Motion in system settings.
public nonisolated struct AdaptiveAnimationModifier<V: Equatable>: ViewModifier {
    /// The animation to apply when Reduce Motion is disabled.
    public let animation: Animation
    /// The value to observe for animation triggers.
    public let value: V
    /// The animation applied when Reduce Motion is enabled. Defaults to `.linear(duration: 0.01)`.
    public let reducedMotionFallback: Animation

    @Environment(\.prefersReducedMotion) private var reduceMotion

    /// Creates an adaptive animation modifier.
    /// - Parameters:
    ///   - animation: The animation to apply when Reduce Motion is disabled.
    ///   - value: The value to observe for animation triggers.
    ///   - reducedMotionFallback: The animation applied when Reduce Motion is enabled.
    public init(
        animation: Animation,
        value: V,
        reducedMotionFallback: Animation = .linear(duration: 0.01)
    ) {
        self.animation = animation
        self.value = value
        self.reducedMotionFallback = reducedMotionFallback
    }

    public func body(content: Content) -> some View {
        content.modifier(MotionAwareAnimationModifier(
            animation: animation,
            reducedAnimation: reducedMotionFallback,
            value: value,
            reduceMotionOverride: reduceMotion
        ))
    }
}

// MARK: - View Extension

extension View {
    /// Applies an animation that respects the user's Reduce Motion preference.
    ///
    /// When Reduce Motion is enabled, the animation is replaced with a
    /// configurable fallback (default: `.linear(duration: 0.01)`).
    public func adaptiveAnimation(
        _ animation: Animation,
        value: some Equatable,
        reducedMotionFallback: Animation = .linear(duration: 0.01)
    ) -> some View {
        modifier(AdaptiveAnimationModifier(
            animation: animation,
            value: value,
            reducedMotionFallback: reducedMotionFallback
        ))
    }
}
