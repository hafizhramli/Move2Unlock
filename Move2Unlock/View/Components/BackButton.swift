import SwiftUI

struct BackButton: View {
    var action: () -> Void
    
    var body: some View {
        Button(action: {
            action()
        }) {
            ZStack {
                // Latar belakang tombol bulat putih dengan bayangan tipis
                Circle()
                    .fill(Color.white)
                    .frame(width: 44, height: 44)
                    .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 3)
                
                // Ikon panah kembali (kiri)
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
            }
        }
        .buttonStyle(PlainButtonStyle()) // Menghindari efek biru default dari sistem jika ada
    }
}

#Preview {
    ZStack {
        // Latar belakang abu-abu untuk memperlihatkan bayangan tombol putih
        Color(.systemGray6).ignoresSafeArea()
        
        BackButton(action: {
            print("Back tapped")
        })
    }
}
