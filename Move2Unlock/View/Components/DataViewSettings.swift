import SwiftUI

struct DataViewSettings: View {
    // Properti yang dapat diubah nilainya sehingga komponen ini bersifat reusable
    @Binding var value: Int
    var subtitle: String = "Steps"
    var title: String = "Step Count"
    var stepperType: ModalStepperType = .step
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            // Konten Tengah
            VStack(spacing: 2) {
                Text("\(value)")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.black)
                
                Text(subtitle)
                    .font(.caption2)
                    .foregroundColor(.black)
                
                Spacer()
                    .frame(height: 12)
                
                Text(title)
                    .font(.callout)
                    .bold()
                    .foregroundColor(.black)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            
            // Panah Expand dari komponen terpisah
            EnclosureExpandView(stepperType: stepperType, value: $value)
                .padding(.top, 16)
                .padding(.trailing, 16)
        }
        .frame(width: 175, height: 155)
        .background(.ultraThinMaterial) // Memberikan efek blur/kaca transparan
        // Bisa tambahkan tint tipis jika ingin warnanya lebih ke arah putih:
        // .background(Color.white.opacity(0.1))
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.4), lineWidth: 1) // Garis tepi memantulkan cahaya
        )
        .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 10)
    }
}

#Preview {
    ZStack {
        // Latar belakang abu-abu untuk memperlihatkan warna putih card
        Color(.systemGray6).ignoresSafeArea()
        
        // Contoh Penggunaan
        DataViewSettings(value: .constant(432), subtitle: "Steps", title: "Step Count")
    }
}
