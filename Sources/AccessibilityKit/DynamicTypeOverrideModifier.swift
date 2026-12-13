import SwiftUI

// MARK: - DynamicTypeOverrideModifier

/// Conditionally overrides the Dynamic Type size for a view hierarchy.
///
/// When `size` is non-nil, applies `.dynamicTypeSize(size)`. When nil, the view
/// inherits the system or parent Dynamic Type size unchanged.
public nonisolated struct DynamicTypeOverrideModifier: ViewModifier {
    /// The Dynamic Type size to apply, or nil to inherit the system setting.
    public let size: DynamicTypeSize?

    /// Creates a Dynamic Type override modifier.
    /// - Parameter size: The Dynamic Type size to apply, or nil for no override.
    public init(size: DynamicTypeSize?) {
        self.size = size
    }

    public func body(content: Content) -> some View {
        if let size {
            content.dynamicTypeSize(size)
        } else {
            content
        }
    }
}

// MARK: - View Extension

extension View {
    /// Conditionally overrides the Dynamic Type size.
    ///
    /// When `size` is non-nil, forces the specified Dynamic Type size on this view hierarchy.
    /// When nil, inherits the system or parent size unchanged.
    /// - Parameter size: The Dynamic Type size to apply, or nil for no override.
    public func dynamicTypeOverride(_ size: DynamicTypeSize?) -> some View {
        modifier(DynamicTypeOverrideModifier(size: size))
    }
}
