import SwiftUI

struct EnclosureExpandView: View {
    @State private var isExpanded = false
    
    var body: some View {
        // Tombol pemicu expand
        Button(action: {
            withAnimation(.easeInOut(duration: 0.3)) {
                isExpanded.toggle()
            }
        }) {
            CustomArrowIcon(size: 18)
                // CustomArrowIcon aslinya menghadap KANAN.
                // 0 derajat = hadap KANAN (keadaan awal/tertutup).
                // 90 derajat = hadap BAWAH (saat terbuka/di-klik).
                .rotationEffect(.degrees(isExpanded ? 90 : 0))
        }
        .buttonStyle(PlainButtonStyle())
        // Contoh implementasi untuk expand / memunculkan sheet
        .sheet(isPresented: $isExpanded) {
            ModalContentView()
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }
}

// MARK: - Konten di dalam Modal
struct ModalContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Detail Langkah")
                .font(.headline)
                .padding(.top, 30)
            
            Text("432 Steps")
                .font(.system(size: 40, weight: .bold))
            
            Spacer()
        }
        .padding()
    }
}

// MARK: - Custom Arrow Icon
struct CustomArrowIcon: View {
    var size: CGFloat = 18
    
    var body: some View {
        ZStack {
            // Bagian Chevron Hitam
            CustomChevron()
                .stroke(Color.black, style: StrokeStyle(lineWidth: size * 0.15, lineCap: .round, lineJoin: .round))
            
            // Bagian Ekor Biru
            CustomTail()
                .stroke(Color.blue, style: StrokeStyle(lineWidth: size * 0.1, lineCap: .round))
        }
        .frame(width: size, height: size)
    }
}

struct CustomChevron: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.width * 0.3, y: rect.height * 0.25))
        path.addLine(to: CGPoint(x: rect.width * 0.7, y: rect.height * 0.5))
        path.addLine(to: CGPoint(x: rect.width * 0.3, y: rect.height * 0.75))
        return path
    }
}

struct CustomTail: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.width * 0.3, y: rect.height * 0.75))
        path.addQuadCurve(to: CGPoint(x: rect.width * 0.5, y: rect.height * 0.9),
                          control: CGPoint(x: rect.width * 0.3, y: rect.height * 0.9))
        return path
    }
}

#Preview {
    EnclosureExpandView()
}
