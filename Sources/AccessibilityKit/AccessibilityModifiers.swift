import SwiftUI

// MARK: - Heading

extension View {
    /// Marks a view as a section heading for VoiceOver rotor navigation.
    /// - Parameter label: Optional label override. If nil, the view's existing text is used.
    public func accessibleHeading(_ label: String? = nil) -> some View {
        self
            .ifLetAccessibility(label) { view, text in
                view.accessibilityLabel(text)
            }
            .accessibilityAddTraits(.isHeader)
    }
}

// MARK: - Row

extension View {
    /// Standard accessible list row. Combines children, applies label, hint, and traits.
    /// - Parameters:
    ///   - label: The VoiceOver label announced when the row receives focus.
    ///   - hint: An optional hint describing the result of activating the row.
    ///   - traits: Accessibility traits for the row. Defaults to `.isButton`.
    public func accessibleRow(
        label: String,
        hint: String? = nil,
        traits: AccessibilityTraits = .isButton
    ) -> some View {
        self
            .accessibilityElement(children: .combine)
            .accessibilityLabel(label)
            .ifLetAccessibility(hint) { view, text in
                view.accessibilityHint(text)
            }
            .accessibilityAddTraits(traits)
    }
}

// MARK: - Status Row

extension View {
    /// Row with a health or status value announced separately from the label.
    /// - Parameters:
    ///   - label: The VoiceOver label for the row.
    ///   - status: The status value announced as the accessibility value (e.g. "Connected", "Error").
    public func accessibleStatusRow(label: String, status: String) -> some View {
        self
            .accessibilityElement(children: .combine)
            .accessibilityLabel(label)
            .accessibilityValue(status)
    }
}

// MARK: - Progress

extension View {
    /// Accessible progress indicator with percentage announcement.
    /// - Parameters:
    ///   - label: The VoiceOver label for the progress indicator (e.g. "Upload progress").
    ///   - value: The current progress value.
    ///   - total: The total value representing 100% completion. Defaults to `100`.
    public func accessibleProgress(label: String, value: Double, total: Double = 100) -> some View {
        let percent = accessibilityPercent(value: value, total: total)
        return self
            .accessibilityLabel(label)
            .accessibilityValue("\(percent) percent")
    }
}

// MARK: - Metric

extension View {
    /// Accessible metric tile that combines label, value, and unit into a single announcement.
    /// - Parameters:
    ///   - label: The metric name (e.g. "Tempo").
    ///   - value: The metric value (e.g. "120").
    ///   - unit: The unit of measurement (e.g. "BPM").
    public func accessibleMetric(label: String, value: String, unit: String) -> some View {
        let combinedLabel = accessibilityMetricLabel(label: label, value: value, unit: unit)
        return self
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(combinedLabel)
    }
}

// MARK: - Toggle

extension View {
    /// Accessible toggle row with on/off state announcement.
    /// - Parameters:
    ///   - label: The VoiceOver label for the toggle.
    ///   - isOn: The current toggle state, announced as "on" or "off".
    public func accessibleToggle(label: String, isOn: Bool) -> some View {
        self
            .accessibilityElement(children: .combine)
            .accessibilityLabel(label)
            .accessibilityValue(isOn ? "on" : "off")
            .accessibilityAddTraits(.isToggle)
    }
}

// MARK: - Chart

extension View {
    /// Accessible chart or graph with title and summary for VoiceOver.
    ///
    /// Hides chart children (visual-only elements) from the accessibility tree
    /// and replaces them with a single label/value announcement.
    /// - Parameters:
    ///   - title: The chart title announced as the accessibility label.
    ///   - summary: A textual summary of the chart data announced as the accessibility value.
    public func accessibleChart(title: String, summary: String) -> some View {
        self
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(title)
            .accessibilityValue(summary)
    }
}

// MARK: - Scaled Icon

extension View {
    /// Scales an icon with Dynamic Type, clamped at 1.5x to prevent overflow.
    /// - Parameter size: The base icon size at the default Dynamic Type setting.
    public func scaledIcon(size: CGFloat) -> some View {
        modifier(ScaledIconSizeModifier(baseSize: size))
    }
}

// MARK: - ScaledIconSizeModifier

/// A view modifier that scales an icon's frame with Dynamic Type, clamped at 1.5x.
///
/// Uses `@ScaledMetric` relative to `.body` text style to compute a scale factor,
/// then applies `frame(width:height:)` with the scaled size. The 1.5x clamp prevents
/// icons from overflowing their containers at the largest accessibility text sizes.
///
/// Prefer using the ``SwiftUICore/View/scaledIcon(size:)`` convenience modifier
/// rather than applying this modifier directly.
public nonisolated struct ScaledIconSizeModifier: ViewModifier {
    /// The base icon size at the default Dynamic Type setting.
    public let baseSize: CGFloat

    /// Creates a scaled icon size modifier.
    /// - Parameter baseSize: The base icon size at the default Dynamic Type setting.
    public init(baseSize: CGFloat) {
        self.baseSize = baseSize
    }

    @ScaledMetric(relativeTo: .body) private var reference: CGFloat = 100

    public func body(content: Content) -> some View {
        let scale = min(reference / 100, 1.5)
        let size = baseSize * scale
        content.frame(width: size, height: size)
    }
}

// MARK: - Scaled Spacing

extension View {
    /// Applies Dynamic Type-scaled spacing as padding, clamped at 1.5x.
    /// - Parameter spacing: The base spacing at the default Dynamic Type setting.
    public func scaledSpacing(_ spacing: CGFloat) -> some View {
        modifier(ScaledSpacingModifier(baseSpacing: spacing))
    }
}

// MARK: - ScaledSpacingModifier

/// A view modifier that scales padding with Dynamic Type, clamped at 1.5x.
///
/// Uses `@ScaledMetric` relative to `.body` text style to compute a scale factor,
/// then applies uniform `padding` with the scaled spacing value. The 1.5x clamp
/// prevents excessive padding at the largest accessibility text sizes.
///
/// Prefer using the ``SwiftUICore/View/scaledSpacing(_:)`` convenience modifier
/// rather than applying this modifier directly.
public nonisolated struct ScaledSpacingModifier: ViewModifier {
    /// The base spacing at the default Dynamic Type setting.
    public let baseSpacing: CGFloat

    /// Creates a scaled spacing modifier.
    /// - Parameter baseSpacing: The base spacing at the default Dynamic Type setting.
    public init(baseSpacing: CGFloat) {
        self.baseSpacing = baseSpacing
    }

    @ScaledMetric(relativeTo: .body) private var reference: CGFloat = 100

    public func body(content: Content) -> some View {
        let scale = min(reference / 100, 1.5)
        let spacing = baseSpacing * scale
        content.padding(spacing)
    }
}

// MARK: - Internal Helpers

/// Builds the combined accessibility label for a metric tile, filtering empty components.
func accessibilityMetricLabel(label: String, value: String, unit: String) -> String {
    let valueUnit = [value, unit].filter { !$0.isEmpty }.joined(separator: " ")
    let components = [label, valueUnit].filter { !$0.isEmpty }
    return components.joined(separator: ", ")
}

/// Computes the accessibility percentage for a progress indicator, clamped to 0–100.
func accessibilityPercent(value: Double, total: Double) -> Int {
    guard value.isFinite, total.isFinite, total > 0, value > 0 else {
        return 0
    }
    guard value < total else {
        return 100
    }
    return Int(value / total * 100)
}

// MARK: - View Helpers

extension View {
    /// Applies a transform only when the optional value is non-nil, returning `self` unchanged otherwise.
    ///
    /// Used internally to conditionally apply accessibility attributes (e.g. an optional hint)
    /// without introducing nested `if`/`else` in modifier chains.
    @ViewBuilder
    func ifLetAccessibility<T, Result: View>(_ value: T?, transform: (Self, T) -> Result) -> some View {
        if let value {
            transform(self, value)
        } else {
            self
        }
    }
}
