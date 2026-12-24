import DesignTokens
import SwiftUI

// MARK: - AdaptiveAnimationModifier

/// Animates changes of a value, substituting a fallback animation when motion should be reduced.
///
/// Motion is reduced when ``SwiftUICore/EnvironmentValues/prefersReducedMotion`` is true: the system setting
/// or the app's own preference is on. Most callers use
/// ``SwiftUICore/View/adaptiveAnimation(_:value:reducedMotionFallback:)``.
public nonisolated struct AdaptiveAnimationModifier<V: Equatable>: ViewModifier {
    /// The animation to apply when motion is not reduced.
    public let animation: Animation
    /// The value whose changes are animated.
    public let value: V
    /// The animation to apply when motion is reduced. Defaults to `.linear(duration: 0.01)`, in seconds.
    public let reducedMotionFallback: Animation

    @Environment(\.prefersReducedMotion) private var reduceMotion

    /// Creates an adaptive animation modifier.
    /// - Parameters:
    ///   - animation: The animation to apply when motion is not reduced.
    ///   - value: The value whose changes are animated.
    ///   - reducedMotionFallback: The animation to apply when motion is reduced.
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
    /// Animates changes of `value`, using a fallback when motion should be reduced.
    ///
    /// Motion is reduced when the system's Reduce Motion setting or
    /// ``SwiftUICore/EnvironmentValues/appReduceMotion`` is on. Setting `appReduceMotion` to `false` does not
    /// override the system setting. Set it on an ancestor, or after this modifier in the same chain.
    ///
    /// Apply this after the effects it should animate, such as `scaleEffect` or `opacity`; effects added
    /// later in the chain are outside it.
    ///
    /// The fallback changes the timing, not the end state: a view that moves or scales still does so, almost
    /// at once by default. To replace the effect itself, use
    /// ``SwiftUICore/View/withReducedMotion(normal:reduced:)``.
    ///
    /// - Parameters:
    ///   - animation: The animation to apply when motion is not reduced.
    ///   - value: The value whose changes are animated. Changes to other state do not trigger it.
    ///   - reducedMotionFallback: The animation to apply when motion is reduced. Defaults to
    ///     `.linear(duration: 0.01)`, in seconds. It is used as given, so choose one without large or
    ///     repeating movement.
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
