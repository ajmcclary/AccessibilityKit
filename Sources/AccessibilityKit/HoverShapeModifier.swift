import SwiftUI

#if os(visionOS)
    /// Sets the hover effect content shape to a rounded rectangle.
    ///
    /// Apply to interactive elements (buttons, cards, rows) so the visionOS hover
    /// highlight follows the element's visual corner radius.
    public nonisolated struct HoverShapeModifier: ViewModifier {
        /// The corner radius for the hover highlight shape. Defaults to 12pt.
        public var cornerRadius: CGFloat

        /// Creates a hover shape modifier.
        /// - Parameter cornerRadius: The corner radius for the hover highlight shape.
        public init(cornerRadius: CGFloat = 12) {
            self.cornerRadius = cornerRadius
        }

        public func body(content: Content) -> some View {
            content
                .contentShape(.hoverEffect, RoundedRectangle(cornerRadius: cornerRadius))
        }
    }

    extension View {
        /// Applies a rounded-rectangle hover effect content shape.
        ///
        /// - Parameter cornerRadius: The corner radius for the hover highlight shape.
        ///   Pass your design token value (e.g. `Tokens.shape.radius.card`).
        public func hoverShape(cornerRadius: CGFloat = 12) -> some View {
            modifier(HoverShapeModifier(cornerRadius: cornerRadius))
        }
    }
#endif
