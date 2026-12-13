@testable import AccessibilityKit
import SwiftUI
import Testing

@Suite("MotionAndHitTargetModifiers")
@MainActor
struct MotionAndHitTargetTests {
    // MARK: - AdaptiveAnimationModifier

    @Test("adaptiveAnimation compiles with default fallback")
    func adaptiveAnimation_whenDefaultFallback_compiles() {
        _ = Text("Hello").adaptiveAnimation(.easeInOut, value: true)
    }

    @Test("adaptiveAnimation compiles with custom fallback")
    func adaptiveAnimation_whenCustomFallback_compiles() {
        _ = Text("Hello").adaptiveAnimation(
            .spring,
            value: 0.5,
            reducedMotionFallback: .linear(duration: 0.1)
        )
    }

    // MARK: - MinimumHitTargetModifier

    @Test("HitTarget.wcagMinimum equals 44")
    func hitTarget_wcagMinimum_equals44() {
        #expect(HitTarget.wcagMinimum == 44)
    }

    @Test("MinimumHitTargetModifier defaults to the platform minimum")
    func minimumHitTargetModifier_whenDefaultInit_usesPlatformMinimum() {
        let mod = MinimumHitTargetModifier()
        #expect(mod.minWidth == HitTarget.platformMinimum)
        #expect(mod.minHeight == HitTarget.platformMinimum)
    }

    @Test("HitTarget.platformMinimum is 60 on visionOS and 44 on every other platform")
    func hitTarget_platformMinimum_matchesPlatform() {
        #if os(visionOS)
            #expect(HitTarget.platformMinimum == 60)
        #else
            #expect(HitTarget.platformMinimum == 44)
        #endif
    }

    @Test("MinimumHitTargetModifier stores custom dimensions")
    func minimumHitTargetModifier_whenCustomSizes_storesDimensions() {
        let mod = MinimumHitTargetModifier(minWidth: 60, minHeight: 48)
        #expect(mod.minWidth == 60)
        #expect(mod.minHeight == 48)
    }

    @Test("minimumHitTarget compiles with defaults")
    func minimumHitTarget_whenDefaults_compiles() {
        _ = Text("Tap").minimumHitTarget()
    }

    @Test("minimumHitTarget compiles with custom sizes")
    func minimumHitTarget_whenCustomSizes_compiles() {
        _ = Text("Tap").minimumHitTarget(width: 60, height: 60)
    }

    // MARK: - ReducedMotionSwitch

    @Test("withReducedMotion compiles with both branches")
    func withReducedMotion_whenBothBranches_compiles() {
        _ = Text("Base")
            .withReducedMotion(
                normal: { base in base },
                reduced: { base in base.opacity(0.5) }
            )
    }

    @Test("withReducedMotion accepts different return types per branch")
    func withReducedMotion_whenDifferentBranches_compiles() {
        _ = Text("Base")
            .withReducedMotion(
                normal: { base in base.scaleEffect(1.2) },
                reduced: { base in base.opacity(0.5) }
            )
    }

    // MARK: - Edge Cases

    @Test("minimumHitTarget with zero dimensions does not crash")
    func minimumHitTarget_whenZeroDimensions_doesNotCrash() {
        _ = Text("Tap").minimumHitTarget(width: 0, height: 0)
    }
}
