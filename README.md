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
            Button { isExpanded.toggle() } label: {
                Text("Details").minimumHitTarget()
            }
        }
        .accessibleStatusRow(label: name, status: status)
        .adaptiveAnimation(.spring(duration: 0.3), value: isExpanded)
    }
}
```

### Touch targets and reduced motion

```swift
import AccessibilityKit
import SwiftUI

struct FavoriteButton: View {
    @State private var isFavorite = false

    var body: some View {
        Button { isFavorite.toggle() } label: {
            Image(systemName: isFavorite ? "star.fill" : "star")
                .scaleEffect(isFavorite ? 1.2 : 1)
                .adaptiveAnimation(.spring(duration: 0.3), value: isFavorite)
                .minimumHitTarget(width: 120)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Favorite")
        .accessibilityAddTraits(isFavorite ? .isSelected : [])
    }
}
```

At its ideal size the button is 120 points wide and `HitTarget.platformMinimum` high: 60 points on visionOS, 44
elsewhere. The star springs between sizes. With Reduce Motion on, or under `.environment(\.appReduceMotion, true)`,
it reaches the same size almost at once.

- **Order.** `adaptiveAnimation` follows the `scaleEffect` it animates. `minimumHitTarget` goes inside the button's
  label, so the enlarged area belongs to the button.
- **Overrides.** An explicit width or height replaces the platform default, even with a smaller value. Use
  `max(48, HitTarget.platformMinimum)` to ask for 48 points without going below the platform's default.
- **Conformance.** `HitTarget.wcagMinimum` is a fixed 44 points. Using it does not establish WCAG conformance.

Check hit testing and VoiceOver by hand, on each platform you ship.

Hit testing, with VoiceOver off:

1. Add `.border(.red)` after `minimumHitTarget(width: 120)` to see the target.
2. Tap or click near each edge inside the border, away from the star. The star should toggle each time.
3. Tap or click just outside the border. The star should not change.

VoiceOver:

1. Turn VoiceOver on and move to the button. It should be one element, announced as "Favorite" and a button.
2. Activate it. The star should fill, and VoiceOver should report the button as selected.
3. Activate it again. The selected state should clear.

## Testing

```bash
swift test
```

## License

MIT. See [LICENSE](LICENSE).
