import SwiftUI

/// The floating "add" button on the list screens: marigold fill, ink outline, small hard ink shadow.
struct FloatingAddButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "plus")
                .font(.title2.weight(.semibold))
                .foregroundStyle(Color.accentOn)
                .frame(width: 58, height: 58)
                .background(Circle().fill(Color.hueMarigold))
                .overlay(Circle().stroke(Color.ink, lineWidth: 1.5))
                // Hard shadow is its own shape behind the button, so it doesn't also
                // shadow the plus glyph (which made the icon look doubled and the ring heavy).
                .background(Circle().fill(Color.ink).offset(x: 2, y: 2))
        }
        .accessibilityLabel("Add link")
    }
}
