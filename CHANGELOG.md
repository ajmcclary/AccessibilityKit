# Changelog

All notable changes to AccessibilityKit are documented in this file.

## [1.0.0] - 2026-12-12

First release.

- Label and trait modifiers: `accessibleHeading`, `accessibleRow`, `accessibleStatusRow`, `accessibleProgress`,
  `accessibleMetric`, `accessibleToggle` and `accessibleChart`.
- Dynamic Type: `scaledIcon(size:)`, `scaledSpacing(_:)` and `dynamicTypeOverride(_:)`.
- Reduce Motion: `adaptiveAnimation(_:value:)`, `withReducedMotion(normal:reduced:)` and the `appReduceMotion` and
  `prefersReducedMotion` environment values.
- `minimumHitTarget()` and `HitTarget`; on visionOS, `hoverShape(cornerRadius:)`.
- The `highContrastEnabled` environment value.
