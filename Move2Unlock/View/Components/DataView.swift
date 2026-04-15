import SwiftUI

struct DataView: View {
    // Properti yang dapat diubah nilainya sehingga komponen ini bersifat reusable
    var value: String = "432"
    var subtitle: String = "Steps"
    var title: String = "Step Count"
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            // Konten Tengah
            VStack(spacing: 2) {
                Text(value)
                    .font(.system(size: 36, weight: .bold, design: .default))
                    .foregroundColor(.black)
                
                Text(subtitle)
                    .font(.system(size: 14, weight: .bold, design: .default))
                    .foregroundColor(.black)
                
                Spacer()
                    .frame(height: 12)
                
                Text(title)
                    .font(.system(size: 16, weight: .regular, design: .default))
                    .foregroundColor(.black)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            
            // Panah Expand dari komponen terpisah
            EnclosureExpandView()
                .padding(.top, 16)
                .padding(.trailing, 16)
        }
        .frame(width: 155, height: 155)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 30))
        .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
    }
}

#Preview {
    ZStack {
        // Latar belakang abu-abu untuk memperlihatkan warna putih card
        Color(.systemGray6).ignoresSafeArea()
        
        // Contoh Penggunaan
        DataView(value: "432", subtitle: "Steps", title: "Step Count")
    }
}
