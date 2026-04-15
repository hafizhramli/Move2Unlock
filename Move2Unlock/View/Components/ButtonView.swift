import SwiftUI

struct ButtonView: View {
    // Properti dinamis
    var title: String
    var action: () -> Void
    
    // Spesifikasi desain tetap (Fixed Constants)
    private let width: CGFloat = 356
    private let height: CGFloat = 50
    private let primaryBlue = Color(hex: "#007AFF")

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .bold)) // Ukuran font standar yang clean
                .foregroundColor(.white)
                .frame(width: width, height: height)
                .background(primaryBlue)
                .cornerRadius(25) // Memberikan tampilan yang modern
        }
        .buttonStyle(PlainButtonStyle()) // Menghilangkan efek default yang tidak diinginkan
        .contentShape(Rectangle())       // Memastikan seluruh area 356x50 bisa di-tap
    }
}

// MARK: - Hex Color Helper
// Kita masukkan ke dalam file yang sama agar komponen ini mandiri (standalone)
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        switch hex.count {
        case 6: // RGB (24-bit)
            (r, g, b) = (int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (255, 255, 255)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: 1
        )
    }
}

// Preview untuk memudahkan desain di Xcode Canvas
#Preview {
    ButtonView(title: "Hello, World!", action: { })
}
