@testable import AccessibilityKit
import SwiftUI
import Testing

@Suite("AccessibilityModifiers")
@MainActor
struct AccessibilityModifiersTests {
    // MARK: - Heading

    @Test("accessibleHeading compiles without label")
    func accessibleHeading_whenNoLabel_compiles() {
        _ = Text("Section").accessibleHeading()
    }

    @Test("accessibleHeading compiles with label")
    func accessibleHeading_whenLabelProvided_compiles() {
        _ = Text("Section").accessibleHeading("Custom Label")
    }

    // MARK: - Row

    @Test("accessibleRow compiles with defaults")
    func accessibleRow_whenDefaultParams_compiles() {
        _ = Text("Row").accessibleRow(label: "Test Row")
    }

    @Test("accessibleRow compiles with hint and traits")
    func accessibleRow_whenHintAndTraits_compiles() {
        _ = Text("Row").accessibleRow(
            label: "Test Row",
            hint: "Double tap to view",
            traits: [.isButton, .isSelected]
        )
    }

    // MARK: - Status Row

    @Test("accessibleStatusRow compiles")
    func accessibleStatusRow_whenCalled_compiles() {
        _ = Text("Status").accessibleStatusRow(label: "Pod", status: "Running")
    }

    // MARK: - Progress

    @Test("accessibleProgress compiles")
    func accessibleProgress_whenNormalValue_compiles() {
        _ = Text("75%").accessibleProgress(label: "CPU", value: 75)
    }

    @Test("accessibleProgress clamps value exceeding total to 100%")
    func accessibleProgress_whenValueExceedsTotal_clamps() {
        #expect(accessibilityPercent(value: 150, total: 100) == 100)
        #expect(accessibilityPercent(value: 1e30, total: 1) == 100)
        #expect(accessibilityPercent(value: 1, total: .leastNonzeroMagnitude) == 100)
    }

    @Test("accessibleProgress clamps negative value to 0%")
    func accessibleProgress_whenNegativeValue_clamps() {
        #expect(accessibilityPercent(value: -10, total: 100) == 0)
    }

    @Test("accessibleProgress handles zero total gracefully")
    func accessibleProgress_whenZeroTotal_returnsZero() {
        #expect(accessibilityPercent(value: 50, total: 0) == 0)
    }

    @Test("accessibleProgress uses custom total")
    func accessibleProgress_whenCustomTotal_computesCorrectly() {
        #expect(accessibilityPercent(value: 5, total: 10) == 50)
    }

    @Test("accessibleProgress computes normal percentage")
    func accessibleProgress_whenNormalValue_computesCorrectly() {
        #expect(accessibilityPercent(value: 75, total: 100) == 75)
    }

    @Test("accessibleProgress handles NaN value")
    func accessibleProgress_whenNaN_returnsZero() {
        #expect(accessibilityPercent(value: Double.nan, total: 100) == 0)
    }

    // MARK: - Metric

    @Test("accessibleMetric compiles")
    func accessibleMetric_whenCalled_compiles() {
        _ = Text("73%").accessibleMetric(label: "CPU usage", value: "73", unit: "percent")
    }

    @Test("accessibleMetric produces clean label for normal inputs")
    func accessibleMetric_whenNormalInputs_producesCorrectLabel() {
        #expect(accessibilityMetricLabel(label: "CPU usage", value: "73", unit: "percent") == "CPU usage, 73 percent")
    }

    @Test("accessibleMetric produces empty label for all-empty inputs")
    func accessibleMetric_whenAllEmpty_producesEmptyLabel() {
        #expect(accessibilityMetricLabel(label: "", value: "", unit: "").isEmpty)
    }

    @Test("accessibleMetric handles label-only input")
    func accessibleMetric_whenLabelOnly_producesLabelOnly() {
        #expect(accessibilityMetricLabel(label: "Tempo", value: "", unit: "") == "Tempo")
    }

    @Test("accessibleMetric handles value without unit")
    func accessibleMetric_whenNoUnit_omitsTrailingSpace() {
        #expect(accessibilityMetricLabel(label: "Score", value: "42", unit: "") == "Score, 42")
    }

    // MARK: - Toggle

    @Test("accessibleToggle compiles when on")
    func accessibleToggle_whenOn_compiles() {
        _ = Text("Feature").accessibleToggle(label: "Dark mode", isOn: true)
    }

    @Test("accessibleToggle compiles when off")
    func accessibleToggle_whenOff_compiles() {
        _ = Text("Feature").accessibleToggle(label: "Dark mode", isOn: false)
    }

    // MARK: - Chart

    @Test("accessibleChart compiles")
    func accessibleChart_whenCalled_compiles() {
        _ = Text("Chart").accessibleChart(title: "Latency", summary: "Currently 120ms")
    }

    // MARK: - Scaled Icon

    @Test("scaledIcon compiles")
    func scaledIcon_whenCalled_compiles() {
        _ = Image(systemName: "star").scaledIcon(size: 24)
    }

    @Test("ScaledIconSizeModifier stores base size")
    func scaledIconSizeModifier_whenCreated_storesBaseSize() {
        let modifier = ScaledIconSizeModifier(baseSize: 32)
        #expect(modifier.baseSize == 32)
    }

    // MARK: - Scaled Spacing

    @Test("scaledSpacing compiles")
    func scaledSpacing_whenCalled_compiles() {
        _ = Text("Spaced").scaledSpacing(8)
    }

    @Test("ScaledSpacingModifier stores base spacing")
    func scaledSpacingModifier_whenCreated_storesBaseSpacing() {
        let modifier = ScaledSpacingModifier(baseSpacing: 16)
        #expect(modifier.baseSpacing == 16)
    }

    // MARK: - Edge Cases

    @Test("scaledIcon with zero size does not crash")
    func scaledIcon_whenZeroSize_doesNotCrash() {
        _ = Image(systemName: "star").scaledIcon(size: 0)
    }

    @Test("accessibleHeading with empty string label")
    func accessibleHeading_whenEmptyLabel_compiles() {
        _ = Text("Section").accessibleHeading("")
    }
}
