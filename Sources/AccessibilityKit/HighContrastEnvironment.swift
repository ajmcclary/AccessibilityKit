import SwiftUI

// MARK: - Environment Key

extension EnvironmentValues {
    /// Whether the app should render in high-contrast mode.
    ///
    /// Clients typically set this at the root view, combining the user's app preference
    /// with the system `colorSchemeContrast`:
    /// ```swift
    /// .environment(\.highContrastEnabled, userPref || systemContrast == .increased)
    /// ```
    @Entry public var highContrastEnabled: Bool = false
}
