import DesignTokens
import SwiftUI

// MARK: - HitTarget

/// Minimum touch/hit target sizes, in points.
///
/// Use ``platformMinimum`` unless a design calls for a fixed 44 points on every platform.
public nonisolated enum HitTarget {
    /// A fixed 44 points on every platform, including visionOS, where ``platformMinimum`` is larger.
    ///
    /// The number comes from WCAG success criterion 2.5.5 (level AAA), which asks for 44 by 44 CSS pixels
    /// and lists exceptions. The level AA criterion, 2.5.8 in WCAG 2.2, asks for 24 by 24. Using this
    /// constant does not by itself establish conformance with either.
    public static let wcagMinimum: CGFloat = 44
    /// The default for this package's hit target modifiers: 60pt on visionOS, 44pt everywhere else.
    /// One value with DesignTokens' `Tokens.size.touch.minimum`.
    public static var platformMinimum: CGFloat {
        Tokens.size.touch.minimum
    }
}

// MARK: - MinimumHitTargetModifier

/// Gives content a minimum layout size and makes that whole rectangle its interaction shape.
///
/// Most callers use ``SwiftUICore/View/minimumHitTarget(width:height:)``, which describes where to apply it.
public nonisolated struct MinimumHitTargetModifier: ViewModifier {
    /// The minimum interactive width, in points. Defaults to ``HitTarget/platformMinimum``.
    public let minWidth: CGFloat
    /// The minimum interactive height, in points. Defaults to ``HitTarget/platformMinimum``.
    public let minHeight: CGFloat

    /// Creates a minimum hit target modifier.
    /// - Parameters:
    ///   - minWidth: The minimum interactive width, in finite, nonnegative points.
    ///   - minHeight: The minimum interactive height, in finite, nonnegative points.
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
    /// Gives the view a minimum size and makes that whole rectangle its interaction shape.
    ///
    /// Apply it inside a button's label, so the enlarged area belongs to the button:
    ///
    /// ```swift
    /// Button(action: toggle) {
    ///     Image(systemName: "star")
    ///         .minimumHitTarget()
    /// }
    /// .buttonStyle(.plain)
    /// ```
    ///
    /// Applied outside the button, it reserves the same layout space, but check on each platform that the
    /// added margin activates the button. A background applied after this modifier fills the enlarged area;
    /// one applied before it keeps the content's own size.
    ///
    /// Content larger than the minimum keeps its size. The added space takes part in layout, so neighboring
    /// views move to make room.
    ///
    /// - Parameters:
    ///   - width: The minimum width, in finite, nonnegative points. Defaults to
    ///     ``HitTarget/platformMinimum`` (60pt on visionOS, 44pt elsewhere).
    ///   - height: The minimum height, with the same units and default. Each dimension is independent, and an
    ///     explicit value replaces its default even when smaller: 48 is below the visionOS default. Pass
    ///     `max(48, HitTarget.platformMinimum)` to keep the platform's floor.
    public func minimumHitTarget(
        width: CGFloat = HitTarget.platformMinimum,
        height: CGFloat = HitTarget.platformMinimum
    ) -> some View {
        modifier(MinimumHitTargetModifier(minWidth: width, minHeight: height))
    }
}
