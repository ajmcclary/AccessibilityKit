# AccessibilityKit

SwiftUI modifiers for accessibility: labels and traits for common row shapes, Dynamic Type scaling, Reduce Motion
and minimum hit targets.

- **Labels and traits.** `accessibleHeading`, `accessibleRow`, `accessibleStatusRow`, `accessibleProgress`,
  `accessibleMetric`, `accessibleToggle` and `accessibleChart` each apply the label, value and traits that shape
  of view calls for.
- **Dynamic Type.** `scaledIcon(size:)` and `scaledSpacing(_:)` scale a frame or padding with the text size, up to
  1.5 times, and `dynamicTypeOverride(_:)` pins a view tree to one size.
- **Reduce Motion.** `adaptiveAnimation(_:value:)` swaps an animation for a near-instant one, and
  `withReducedMotion(normal:reduced:)` picks between two view transforms. Both honor the system setting and the
  `appReduceMotion` environment value, which an app sets from its own preference.
- **Hit targets.** `minimumHitTarget()` gives a control at least `HitTarget.platformMinimum` in each dimension. On
  visionOS, `hoverShape(cornerRadius:)` sets its hover shape.
- **High contrast.** The `highContrastEnabled` environment value, set by the app at its root view.

AccessibilityKit depends on [DesignKit](https://github.com/ajmcclary/DesignKit) for the `DesignTokens` product,
which supplies the platform's minimum hit target.

## Requirements

- Swift 6.3+ (Swift 6 language mode)
- macOS 15+, iOS 18+, visionOS 2+, watchOS 11+, tvOS 26+

## Installation

```swift
dependencies: [
    .package(url: "https://github.com/ajmcclary/AccessibilityKit.git", from: "1.0.0"),
],
targets: [
    .target(
        name: "MyFeature",
        dependencies: [
            .product(name: "AccessibilityKit", package: "AccessibilityKit"),
        ]
    ),
]
```

## Usage

```swift
import AccessibilityKit
import SwiftUI

struct JobRow: View {
    let name: String
    let status: String
    @State private var isExpanded = false

    var body: some View {
        HStack {
            Image(systemName: "gearshape").scaledIcon(size: 16)
            Text(name)
            Spacer()
            Button("Details") { isExpanded.toggle() }
                .minimumHitTarget()
        }
        .accessibleStatusRow(label: name, status: status)
        .adaptiveAnimation(.spring(duration: 0.3), value: isExpanded)
    }
}
```

## Testing

```bash
swift test
```

## License

MIT. See [LICENSE](LICENSE).
