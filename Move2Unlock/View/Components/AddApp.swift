import SwiftUI

struct AddApp: View {
    var body: some View {
        // Menggunakan NavigationLink untuk mendorong (push) ke halaman PushNavigation
        NavigationLink(destination: PushNavigation()) {
            ZStack {
                // Komponen blur transparan bawaan
                GlassCardView()
                
                // Ikon Tambah (+)
                Image(systemName: "plus")
                    .font(.system(size: 24, weight: .regular))
                    .foregroundColor(.black)
            }
        }
        // Menghilangkan efek warna biru default dari elemen link
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    // Membungkus dalam NavigationStack agar efek pindah halaman bisa dites di Preview
    NavigationStack {
        ZStack {
            Color(.systemGray6).ignoresSafeArea()
            AddApp()
        }
    }
}
