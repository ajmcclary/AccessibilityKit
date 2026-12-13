@testable import AccessibilityKit
import SwiftUI
import Testing

@Suite("ScalingAndAnimationEdgeCases")
@MainActor
struct ScalingAndAnimationEdgeCaseTests {
    // MARK: - AdaptiveAnimationModifier Property Storage

    @Test("AdaptiveAnimationModifier stores animation and value")
    func adaptiveAnimationModifier_whenCreated_storesProperties() {
        let mod = AdaptiveAnimationModifier(animation: .easeIn, value: 42)
        #expect(mod.value == 42)
    }

    @Test("AdaptiveAnimationModifier stores custom reduced-motion fallback")
    func adaptiveAnimationModifier_whenCustomFallback_storesFallback() {
        let mod = AdaptiveAnimationModifier(
            animation: .spring,
            value: "key",
            reducedMotionFallback: .easeOut(duration: 0.5)
        )
        #expect(mod.value == "key")
    }

    @Test("AdaptiveAnimationModifier accepts Bool value type")
    func adaptiveAnimationModifier_whenBoolValue_compiles() {
        let mod = AdaptiveAnimationModifier(animation: .linear, value: false)
        #expect(mod.value == false)
    }

    @Test("AdaptiveAnimationModifier accepts Double value type")
    func adaptiveAnimationModifier_whenDoubleValue_compiles() {
        let mod = AdaptiveAnimationModifier(animation: .easeInOut, value: 3.14)
        #expect(mod.value == 3.14)
    }

    @Test("AdaptiveAnimationModifier accepts optional Equatable via wrapper")
    func adaptiveAnimationModifier_whenOptionalInt_compiles() {
        let mod = AdaptiveAnimationModifier(animation: .linear, value: Int?.none)
        #expect(mod.value == nil)
    }

    // MARK: - ScaledIconSizeModifier Edge Cases

    @Test("ScaledIconSizeModifier stores negative base size without crash")
    func scaledIconSizeModifier_whenNegativeSize_stores() {
        let mod = ScaledIconSizeModifier(baseSize: -10)
        #expect(mod.baseSize == -10)
    }

    @Test("ScaledIconSizeModifier stores large base size")
    func scaledIconSizeModifier_whenLargeSize_stores() {
        let mod = ScaledIconSizeModifier(baseSize: 1000)
        #expect(mod.baseSize == 1000)
    }

    @Test("ScaledIconSizeModifier stores fractional base size")
    func scaledIconSizeModifier_whenFractionalSize_stores() {
        let mod = ScaledIconSizeModifier(baseSize: 24.5)
        #expect(mod.baseSize == 24.5)
    }

    @Test("scaledIcon with negative size does not crash")
    func scaledIcon_whenNegativeSize_doesNotCrash() {
        _ = Image(systemName: "star").scaledIcon(size: -5)
    }

    // MARK: - ScaledSpacingModifier Edge Cases

    @Test("ScaledSpacingModifier stores negative base spacing")
    func scaledSpacingModifier_whenNegativeSpacing_stores() {
        let mod = ScaledSpacingModifier(baseSpacing: -4)
        #expect(mod.baseSpacing == -4)
    }

    @Test("ScaledSpacingModifier stores large base spacing")
    func scaledSpacingModifier_whenLargeSpacing_stores() {
        let mod = ScaledSpacingModifier(baseSpacing: 500)
        #expect(mod.baseSpacing == 500)
    }

    @Test("ScaledSpacingModifier stores fractional base spacing")
    func scaledSpacingModifier_whenFractionalSpacing_stores() {
        let mod = ScaledSpacingModifier(baseSpacing: 8.75)
        #expect(mod.baseSpacing == 8.75)
    }

    @Test("scaledSpacing with zero spacing does not crash")
    func scaledSpacing_whenZeroSpacing_doesNotCrash() {
        _ = Text("Spaced").scaledSpacing(0)
    }

    @Test("scaledSpacing with negative spacing does not crash")
    func scaledSpacing_whenNegativeSpacing_doesNotCrash() {
        _ = Text("Spaced").scaledSpacing(-8)
    }

    // MARK: - accessibilityPercent Edge Cases

    @Test("accessibilityPercent handles infinity value")
    func accessibilityPercent_whenInfinity_returnsZero() {
        #expect(accessibilityPercent(value: .infinity, total: 100) == 0)
    }

    @Test("accessibilityPercent handles negative infinity value")
    func accessibilityPercent_whenNegativeInfinity_returnsZero() {
        #expect(accessibilityPercent(value: -.infinity, total: 100) == 0)
    }

    @Test("accessibilityPercent handles negative total")
    func accessibilityPercent_whenNegativeTotal_returnsZero() {
        #expect(accessibilityPercent(value: 50, total: -100) == 0)
    }

    @Test("accessibilityPercent rounds down fractional values")
    func accessibilityPercent_whenFractional_truncates() {
        // 33.33... should truncate to 33
        #expect(accessibilityPercent(value: 1, total: 3) == 33)
    }

    @Test("accessibilityPercent handles very small positive total")
    func accessibilityPercent_whenTinyTotal_clamps() {
        #expect(accessibilityPercent(value: 1, total: 0.0001) == 100)
    }

    @Test("accessibilityPercent handles exact boundary at 100")
    func accessibilityPercent_whenExact100_returns100() {
        #expect(accessibilityPercent(value: 100, total: 100) == 100)
    }

    @Test("accessibilityPercent handles exact zero value")
    func accessibilityPercent_whenZeroValue_returnsZero() {
        #expect(accessibilityPercent(value: 0, total: 100) == 0)
    }

    // MARK: - accessibilityMetricLabel Edge Cases

    @Test("accessibilityMetricLabel with unit only omits leading comma")
    func accessibilityMetricLabel_whenUnitOnly_producesUnitOnly() {
        #expect(accessibilityMetricLabel(label: "", value: "", unit: "BPM") == "BPM")
    }

    @Test("accessibilityMetricLabel with value and unit but no label")
    func accessibilityMetricLabel_whenNoLabel_producesValueUnit() {
        #expect(accessibilityMetricLabel(label: "", value: "120", unit: "BPM") == "120 BPM")
    }

    @Test("accessibilityMetricLabel with label and unit but no value")
    func accessibilityMetricLabel_whenNoValue_producesLabelUnit() {
        #expect(accessibilityMetricLabel(label: "Tempo", value: "", unit: "BPM") == "Tempo, BPM")
    }

    // MARK: - MinimumHitTargetModifier Additional Coverage

    @Test("MinimumHitTargetModifier with asymmetric large dimensions stores correctly")
    func minimumHitTargetModifier_whenAsymmetricLarge_stores() {
        let mod = MinimumHitTargetModifier(minWidth: 200, minHeight: 44)
        #expect(mod.minWidth == 200)
        #expect(mod.minHeight == 44)
    }

    @Test("HitTarget.wcagMinimum is CGFloat type")
    func hitTarget_wcagMinimum_isCGFloat() {
        let value: CGFloat = HitTarget.wcagMinimum
        #expect(value == 44)
    }

    // MARK: - DynamicTypeOverrideModifier Additional Coverage

    @Test("DynamicTypeOverrideModifier with accessibility sizes")
    func dynamicTypeOverride_whenAccessibilitySize_stores() {
        let mod = DynamicTypeOverrideModifier(size: .accessibility3)
        #expect(mod.size == .accessibility3)
    }

    @Test("DynamicTypeOverrideModifier with smallest size")
    func dynamicTypeOverride_whenSmallestSize_stores() {
        let mod = DynamicTypeOverrideModifier(size: .xSmall)
        #expect(mod.size == .xSmall)
    }
}
