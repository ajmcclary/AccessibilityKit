import DesignTokens
import SwiftUI

// MARK: - HitTarget

/// Minimum touch/hit target sizing constants.
public nonisolated enum HitTarget {
    /// The WCAG 2.1 minimum target size (44pt).
    public static let wcagMinimum: CGFloat = 44
    /// The minimum this platform enforces: 60pt on visionOS, 44pt everywhere else.
    /// One value with DesignTokens' `Tokens.size.touch.minimum`.
    public static var platformMinimum: CGFloat {
        Tokens.size.touch.minimum
    }
}

// MARK: - MinimumHitTargetModifier

/// Enforces a minimum interactive area for accessibility compliance.
public nonisolated struct MinimumHitTargetModifier: ViewModifier {
    /// The minimum interactive width. Defaults to ``HitTarget/platformMinimum``.
    public let minWidth: CGFloat
    /// The minimum interactive height. Defaults to ``HitTarget/platformMinimum``.
    public let minHeight: CGFloat

    /// Creates a minimum hit target modifier.
    /// - Parameters:
    ///   - minWidth: The minimum interactive width.
    ///   - minHeight: The minimum interactive height.
    public init(
        minWidth: CGFloat = HitTarget.platformMinimum,
        minHeight: CGFloat = HitTarget.platformMinimum
    ) {
        self.minWidth = minWidth
        self.minHeight = minHeight
    }

    public func body(content: Content) -> some View {
        content
            .frame(minWidth: minWidth, minHeight: minHeight)
            .contentShape(.interaction, Rectangle())
    }
}

extension View {
    /// Ensures the view meets the platform's minimum interactive target size.
    ///
    /// Both `width` and `height` default to ``HitTarget/platformMinimum`` (60pt on visionOS, 44pt elsewhere).
    public func minimumHitTarget(
        width: CGFloat = HitTarget.platformMinimum,
        height: CGFloat = HitTarget.platformMinimum
    ) -> some View {
        modifier(MinimumHitTargetModifier(minWidth: width, minHeight: height))
    }
}
