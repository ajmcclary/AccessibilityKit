@testable import AccessibilityKit
import SwiftUI
import Testing

@Suite("HighContrastAndOverrideModifiers")
@MainActor
struct HighContrastAndOverrideTests {
    // MARK: - High Contrast Environment

    @Test("highContrastEnabled defaults to false")
    func highContrastEnabled_whenDefault_isFalse() {
        let env = EnvironmentValues()
        #expect(env.highContrastEnabled == false)
    }

    // MARK: - DynamicTypeOverrideModifier

    @Test("DynamicTypeOverrideModifier stores non-nil size")
    func dynamicTypeOverride_whenNonNilSize_storesSize() {
        let modifier = DynamicTypeOverrideModifier(size: .large)
        #expect(modifier.size == .large)
    }

    @Test("DynamicTypeOverrideModifier stores nil size")
    func dynamicTypeOverride_whenNilSize_storesNil() {
        let modifier = DynamicTypeOverrideModifier(size: nil)
        #expect(modifier.size == nil)
    }

    @Test("DynamicTypeOverrideModifier compiles with non-nil size")
    func dynamicTypeOverride_whenNonNilSize_compiles() {
        _ = Text("Hello").modifier(DynamicTypeOverrideModifier(size: .xLarge))
    }

    @Test("DynamicTypeOverrideModifier compiles with nil size (passthrough)")
    func dynamicTypeOverride_whenNilSize_compiles() {
        _ = Text("Hello").modifier(DynamicTypeOverrideModifier(size: nil))
    }

    @Test("dynamicTypeOverride View extension compiles with non-nil size")
    func dynamicTypeOverride_viewExtension_whenNonNilSize_compiles() {
        _ = Text("Hello").dynamicTypeOverride(.large)
    }

    @Test("dynamicTypeOverride View extension compiles with nil (passthrough)")
    func dynamicTypeOverride_viewExtension_whenNil_compiles() {
        _ = Text("Hello").dynamicTypeOverride(nil)
    }

    // MARK: - HoverShapeModifier (visionOS only)

    #if os(visionOS)
        @Test("HoverShapeModifier defaults to corner radius 12")
        func hoverShape_whenDefault_usesRadius12() {
            let modifier = HoverShapeModifier()
            #expect(modifier.cornerRadius == 12)
        }

        @Test("HoverShapeModifier stores custom corner radius")
        func hoverShape_whenCustomRadius_storesRadius() {
            let modifier = HoverShapeModifier(cornerRadius: 20)
            #expect(modifier.cornerRadius == 20)
        }

        @Test("hoverShape compiles with default radius")
        func hoverShape_whenDefaultRadius_compiles() {
            _ = Text("Tap").hoverShape()
        }

        @Test("hoverShape compiles with custom radius")
        func hoverShape_whenCustomRadius_compiles() {
            _ = Text("Tap").hoverShape(cornerRadius: 8)
        }
    #endif
}
